<?php
/** Read-only WordPress CLI checks; owned, isolated local staging fixture only. */
if (!defined('WP_CLI') || !WP_CLI ||
    wp_get_environment_type() !== 'staging' ||
    home_url('/') !== 'http://localhost:18085/') {
    throw new RuntimeException('Run in isolated local staging only.');
}

$checks = 0;
function tn_buyer_check(bool $ok, string $label): void {
    global $checks;
    if (!$ok) throw new RuntimeException($label);
    ++$checks;
}
tn_buyer_check(shortcode_exists('tn_buyer_cost_comparison'), 'shortcode registered');
tn_buyer_check(!wp_script_is('tn-buyer-cost', 'enqueued'), 'not globally enqueued');
\TehNet\BuyerCost\maybe_enqueue_assets();
tn_buyer_check(!wp_script_is('tn-buyer-cost', 'enqueued'), 'no assets without queried shortcode');
$html = do_shortcode('[tn_buyer_cost_comparison] [tn_buyer_cost_comparison]');
tn_buyer_check(substr_count($html, 'data-tn-cost') === 2, 'two isolated sections');
tn_buyer_check(strpos($html, '[tn_buyer_cost_comparison]') === false, 'shortcode rendered');
tn_buyer_check(substr_count($html, 'data-controls hidden') === 2, 'progressive enhancement');
tn_buyer_check(substr_count($html, '<noscript>') === 2, 'fallback present');
tn_buyer_check(!preg_match('/\b(?:action|name)\s*=|<form\b|<script\b/i', $html), 'no submissions or inline scripts');
tn_buyer_check(wp_script_is('tn-buyer-cost', 'enqueued'), 'script enqueued by shortcode');
tn_buyer_check(wp_style_is('tn-buyer-cost', 'enqueued'), 'style enqueued by shortcode');
tn_buyer_check(str_contains(wp_scripts()->registered['tn-buyer-cost']->src, '/mu-plugins/tehnet-buyer-cost-calculator/comparison.js'), 'scoped asset URL');
tn_buyer_check(str_contains(wp_styles()->registered['tn-buyer-cost']->src, '/mu-plugins/tehnet-buyer-cost-calculator/comparison.css'), 'scoped CSS URL');
echo 'BUYER_COST_NATIVE=PASS checks=' . $checks . "\n";
