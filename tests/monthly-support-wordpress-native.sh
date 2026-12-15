#!/usr/bin/env bash
# Run only on an ephemeral GitHub-hosted runner; no live routes or records.
set -euo pipefail
test "${GITHUB_REPOSITORY:-}" = DashSaman/TehNet
test "${RUNNER_ENVIRONMENT:-}" = github-hosted
[[ "${GITHUB_RUN_ID:-}" =~ ^[0-9]+$ ]]
[[ "${GITHUB_RUN_ATTEMPT:-}" =~ ^[0-9]+$ ]]
name="tn-monthly-$GITHUB_RUN_ID-$GITHUB_RUN_ATTEMPT"
dir="$(mktemp -d)"
cleanup() {
  docker rm -f -v "$name-wp" "$name-db" "$name-cli" >/dev/null 2>&1 || true
  docker network rm "$name-net" >/dev/null 2>&1 || true
  test ! -f "$dir/wp" || rm -f -- "$dir/wp"
  rmdir -- "$dir" || true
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
docker run -i --rm --name "$name-wp" --network "$name-net" -e TN_FIXTURE_PASSWORD="$password" -v "$PWD:/src:ro" -v "$dir/wp:/fixture/wp:ro" --entrypoint bash wordpress:7.1.4-php8.3-apache -se <<'FIXTURE'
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
FIXTURE
cleanup
trap - EXIT
if docker inspect "$name-wp" >/dev/null 2>&1 || docker inspect "$name-db" >/dev/null 2>&1 || docker inspect "$name-cli" >/dev/null 2>&1 || docker network inspect "$name-net" >/dev/null 2>&1; then
  echo TN_NATIVE_CLEANUP_FAILED
  exit 1
fi
echo TN_NATIVE_CLEANUP_VERIFIED
