#!/usr/bin/env bash
# Run only on an ephemeral GitHub-hosted runner; no live routes or records.
set -euo pipefail
test "${GITHUB_REPOSITORY:-}" = DashSaman/TehNet
test "${RUNNER_ENVIRONMENT:-}" = github-hosted
[[ "${GITHUB_RUN_ID:-}" =~ ^[0-9]+$ ]]
[[ "${GITHUB_RUN_ATTEMPT:-}" =~ ^[0-9]+$ ]]
name="tn-monthly-$GITHUB_RUN_ID-$GITHUB_RUN_ATTEMPT"
dir="$(mktemp -d /tmp/tn-monthly-web-XXXXXX)"
runner_pid=""
cleanup() {
  docker rm -f -v "$name-wp" "$name-db" "$name-cli" >/dev/null 2>&1 || true
  docker network rm "$name-net" >/dev/null 2>&1 || true
  if test -n "$runner_pid"; then wait "$runner_pid" 2>/dev/null || true; fi
  case "$dir" in /tmp/tn-monthly-web-*) sudo rm -rf -- "$dir";; esac
}
trap cleanup EXIT
password="$(openssl rand -hex 24)"
echo "::add-mask::$password"
docker network create --internal "$name-net" >/dev/null
docker run -d --name "$name-db" --network "$name-net" --network-alias db -e MARIADB_ROOT_PASSWORD="$password" -e MARIADB_DATABASE=wordpress mariadb:11.4.13-noble >/dev/null
for i in {1..40}; do
  if docker exec "$name-db" healthcheck.sh --connect --innodb_initialized >/dev/null 2>&1; then break; fi
  sleep 1
done
docker exec "$name-db" healthcheck.sh --connect --innodb_initialized >/dev/null
docker create --name "$name-cli" wordpress:cli-2.12.0-php8.3 >/dev/null
docker cp "$name-cli:/usr/local/bin/wp" "$dir/wp"
chrome="$(command -v google-chrome)"
npm install --prefix "$dir/pw" --ignore-scripts --no-audit --no-fund playwright@1.56.1 >/dev/null
cat >"$dir/browser.cjs" <<'BROWSER'
const { chromium } = require('playwright');
const assert = require('node:assert/strict');
const host = 'http://fixture.invalid';
(async () => {
  const b = await chromium.launch({executablePath: process.env.TN_CHROME, args:[
    '--no-sandbox','--no-proxy-server','--host-resolver-rules=MAP fixture.invalid 127.0.0.1, MAP * ~NOTFOUND'
  ]});
  let checks = 0;
  const check = (v,m) => {assert.ok(v,m); checks++; console.log('PASS '+m);};
  try {
    for (const width of [375,1280]) {
      const c = await b.newContext({viewport:{width,height:900}, serviceWorkers:'block'});
      let localWrites = 0;
      await c.route('**/*', route => {
        const {origin} = new URL(route.request().url());
        if (origin !== host) return route.abort();
        if (route.request().method() !== 'GET' && route.request().method() !== 'HEAD') {localWrites++;return route.abort();}
        return route.continue();
      });
      const p = await c.newPage();
      const entry = await p.goto(host+'/network-support-contract-guide/');
      const link = p.getByRole('link',{name:'درخواست برآورد قرارداد پشتیبانی ماهانه',exact:true});
      await link.waitFor({state:'visible'});
      check(entry?.ok() && await p.locator('.tn-site-header').count() === 1,'theme guide opens at '+width);
      check(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth+2),'guide fits width '+width);
      const [service] = await Promise.all([p.waitForNavigation(),link.click()]);
      const u = new URL(p.url());
      check(service?.ok() && u.pathname === '/services/' && u.searchParams.get('tn_service_context') === 'support-contract' && u.hash === '#service-request','guide opens intended service anchor at '+width);
      check(await p.locator('#service-request form').isVisible() && await p.locator('select[name="tn_service_context"]').inputValue() === 'support-contract','contract actually selected at '+width);
      const msg = p.locator('textarea[name="tn_message"]');
      check((await msg.getAttribute('placeholder')).includes('۲ شعبه'),'contract form example visible at '+width);
      check(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth+2),'form fits width '+width);
      await p.goto(host+'/services/?tn_service_context=network-support#service-request');
      check(await p.locator('select[name="tn_service_context"]').inputValue() === 'network-support','incident route still uses its intent at '+width);
      check(localWrites === 0,'no fixture form submission at '+width);
      await c.close();
    }
    console.log('TN_THEME_BROWSER_CHECKS='+checks);
  } finally {await b.close();}
})().catch(err=>{console.error(err.message);process.exitCode=1;});

BROWSER
docker run -i --rm --name "$name-wp" --network "$name-net" -e TN_FIXTURE_PASSWORD="$password" -v "$PWD:/src:ro" -v "$dir/wp:/fixture/wp:ro" --entrypoint bash wordpress:7.1.4-php8.3-apache -se <<'FIXTURE' >"$dir/native.log" 2>&1 &
set -eu
cp -a /usr/src/wordpress/. /var/www/html/
cd /var/www/html
php /fixture/wp --allow-root config create --dbname=wordpress --dbuser=root --dbpass="$TN_FIXTURE_PASSWORD" --dbhost=db --skip-check --extra-php <<'CONFIG'
define('WP_ENVIRONMENT_TYPE', 'staging');
define('WP_HTTP_BLOCK_EXTERNAL', true);
define('DISABLE_WP_CRON', true);
CONFIG
php /fixture/wp --allow-root core install --url=http://fixture.invalid --title="Synthetic contract fixture" --admin_user=fixture --admin_password="$TN_FIXTURE_PASSWORD" --admin_email=fixture@example.invalid --skip-email
php /fixture/wp --allow-root option update blog_public 0
cat >/tmp/tn-monthly-acceptance.php <<'PHP'
<?php
if (wp_get_environment_type() !== 'staging' || home_url() !== 'http://fixture.invalid' || !WP_HTTP_BLOCK_EXTERNAL) {
    throw new RuntimeException('Unexpected fixture configuration');
}
require '/src/site/plugins/tehnet-store/includes/class-recaptcha.php';
require '/src/site/plugins/tehnet-store/includes/class-tickets.php';
$ticket = new TehNet_Store_Tickets();
$ticket->register();
$render = static function (array $q): string { $_GET = $q; return do_shortcode('[tn_service_request]'); };
$estimate = $render(['tn_service_context' => 'support-contract']);
$fault = $render(['tn_service_context' => 'network-support']);
$generic = $render(['tn_service_context' => 'general-network']);
$unknown = $render(['tn_service_context' => 'unknown']);
$array = $render(['tn_service_context' => ['support-contract', 'network-support']]);
$missing = $render([]);
$checks = [
    'estimate selected' => substr_count($estimate, '<option value="support-contract" selected>') === 1,
    'fault selected' => substr_count($fault, '<option value="network-support" selected>') === 1,
    'generic selected' => substr_count($generic, '<option value="general-network" selected>') === 1,
    'one selection in each declared route' => count(array_filter([$estimate,$fault,$generic], static fn ($html) => preg_match_all('/<option[^>]*\sselected\b/', $html) === 1)) === 3,
    'no selection for unknown, array, or absent inputs' => !preg_match('/<option[^>]*\sselected\b/', $unknown . $array . $missing),
    'contract-only example' => str_contains($estimate, '۲ شعبه و حدود ۲۵ کاربر داریم') && !str_contains($fault . $generic, '۲ شعبه و حدود ۲۵ کاربر داریم'),
    'incident example preserved' => str_contains($fault, 'ارتباط بین دو بخش قطع می‌شود') && !str_contains($estimate, 'ارتباط بین دو بخش قطع می‌شود'),
    'existing form and nonce stay in fixture' => str_contains($estimate, 'http://fixture.invalid/wp-admin/admin-post.php') && str_contains($estimate, 'name="_wpnonce"') && str_contains($estimate, 'value="tn_ticket_submit"'),
];
foreach ($checks as $name => $ok) {
    if (!$ok) throw new RuntimeException('FAIL ' . $name);
    echo 'PASS ' . $name . PHP_EOL;
}
echo 'TN_NATIVE_CONTRACT_CHECKS=' . count($checks) . PHP_EOL;

$manifest = json_decode(file_get_contents('/src/docs/seo/2026-12-15-monthly-contract-combined-edit-source.json'), true, 512, JSON_THROW_ON_ERROR);
$changes = $manifest['changes'];
$oldGuide = implode("\n\n", array_column($changes, 'before'));
$updatedGuide = $oldGuide;
foreach ($changes as $edit) {
    if (substr_count($updatedGuide, $edit['before']) !== $edit['expectedOccurrenceCount']) {
        throw new RuntimeException('Unexpected fixture source match count');
    }
    $updatedGuide = str_replace($edit['before'], $edit['after'], $updatedGuide);
}
$oldHtml = do_blocks($oldGuide);
$newHtml = do_blocks($updatedGuide);
$link = static function (string $html): string {
    $tags = new WP_HTML_Tag_Processor($html);
    if (!$tags->next_tag('A') || !is_string($href = $tags->get_attribute('href'))) {
        throw new RuntimeException('Missing guide link');
    }
    if ($tags->next_tag('A')) throw new RuntimeException('Unexpected second guide link');
    return $href;
};
$before = wp_parse_url($link($oldHtml));
$after = wp_parse_url($link($newHtml));
parse_str($before['query'] ?? '', $oldQuery);
parse_str($after['query'] ?? '', $newQuery);
$reversed = $updatedGuide;
foreach (array_reverse($changes) as $edit) {
    if (substr_count($reversed, $edit['after']) !== $edit['expectedOccurrenceCount']) {
        throw new RuntimeException('Unexpected fixture rollback match count');
    }
    $reversed = str_replace($edit['after'], $edit['before'], $reversed);
}
$routeChecks = [
    'guide path and anchor are preserved' => ($after['path'] ?? '') === '/services/' && ($after['fragment'] ?? '') === 'service-request' && $after['path'] === $before['path'] && $after['fragment'] === $before['fragment'],
    'guide leads to contract rather than incident' => $oldQuery === ['tn_service_context' => 'network-support'] && $newQuery === ['tn_service_context' => 'support-contract'],
    'target query selects contract in the shortcode and not incident' => substr_count($render($newQuery), '<option value="support-contract" selected>') === 1 && !str_contains($render($newQuery), '<option value="network-support" selected>'),
    'guide label matches contract' => str_contains($newHtml, 'درخواست برآورد قرارداد پشتیبانی ماهانه'),
    'comparison block renders once and keeps heading' => substr_count($newHtml, 'id="compare-equal-branches"') === 1 && str_contains($newHtml, 'چه چیزهایی را قبل از مقایسهٔ قیمت بپرسیم؟'),
    'guide rollback restores exact fixture body' => $reversed === $oldGuide && do_blocks($reversed) === $oldHtml,
];
foreach ($routeChecks as $name => $ok) {
    if (!$ok) throw new RuntimeException('FAIL ' . $name);
    echo 'PASS ' . $name . PHP_EOL;
}
echo 'TN_NATIVE_GUIDE_CHECKS=' . count($routeChecks) . PHP_EOL;
PHP
php /fixture/wp --allow-root --user=1 eval-file /tmp/tn-monthly-acceptance.php
cp -a /src/site/themes/tehnet /var/www/html/wp-content/themes/
mkdir -p /var/www/html/wp-content/mu-plugins
cat >/var/www/html/wp-content/mu-plugins/tn-fixture.php <<'REGISTER'
<?php
add_filter('pre_wp_mail','__return_false',PHP_INT_MAX);
require_once '/src/site/plugins/tehnet-store/includes/class-recaptcha.php';
require_once '/src/site/plugins/tehnet-store/includes/class-tickets.php';
(new TehNet_Store_Tickets())->register();
REGISTER
php /fixture/wp --allow-root theme activate tehnet
php /fixture/wp --allow-root rewrite structure '/%postname%/'
cat >/tmp/tn-browser-seed.php <<'SEED'
<?php
$m = json_decode(file_get_contents('/src/docs/seo/2026-12-15-monthly-contract-combined-edit-source.json'),true,512,JSON_THROW_ON_ERROR);
$guide = implode("\n\n",array_column($m['changes'],'after'));
$pages = [
    ['network-support-contract-guide','راهنمای قرارداد پشتیبانی شبکه',$guide],
    ['services','خدمات شبکه','<!-- wp:html --><div id="service-request">[tn_service_request]</div><!-- /wp:html -->'],
];
foreach($pages as [$slug,$title,$content]) {
    $id=wp_insert_post(['post_type'=>'page','post_status'=>'publish','post_name'=>$slug,'post_title'=>$title,'post_content'=>$content],true);
    if(is_wp_error($id) || !$id) throw new RuntimeException('Cannot seed fixture pages');
}
SEED
php /fixture/wp --allow-root --user=1 eval-file /tmp/tn-browser-seed.php
cat >/tmp/tn-router.php <<'ROUTER'
<?php
$resolved = realpath('/var/www/html' . (parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH) ?? '/'));
if($resolved && str_starts_with($resolved,'/var/www/html/') && is_file($resolved)) return false;
require '/var/www/html/index.php';
ROUTER
echo TN_THEME_FIXTURE_READY
exec php -S 127.0.0.1:80 -t /var/www/html /tmp/tn-router.php
FIXTURE
runner_pid=$!
for i in {1..100}; do
  if grep -q '^TN_THEME_FIXTURE_READY$' "$dir/native.log"; then break; fi
  if ! kill -0 "$runner_pid" 2>/dev/null; then cat "$dir/native.log"; exit 1; fi
  sleep 1
done
cat "$dir/native.log"
grep -q '^TN_THEME_FIXTURE_READY$' "$dir/native.log"
pid="$(docker inspect -f '{{.State.Pid}}' "$name-wp")"
sudo nsenter --target "$pid" --net -- env NODE_PATH="$dir/pw/node_modules" TN_CHROME="$chrome" node "$dir/browser.cjs"
cleanup
trap - EXIT
if docker inspect "$name-wp" >/dev/null 2>&1 || docker inspect "$name-db" >/dev/null 2>&1 || docker inspect "$name-cli" >/dev/null 2>&1 || docker network inspect "$name-net" >/dev/null 2>&1; then
  echo TN_NATIVE_CLEANUP_FAILED
  exit 1
fi
echo TN_NATIVE_CLEANUP_VERIFIED
