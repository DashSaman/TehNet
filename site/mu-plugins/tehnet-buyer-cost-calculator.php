<?php
/**
 * Plugin Name: TehNet Buyer Cost Comparison
 * Description: Scoped, client-only quote and support TCO comparison shortcode.
 * Version: 0.1.0
 */
declare(strict_types=1);

namespace TehNet\BuyerCost;

defined('ABSPATH') || exit;

const SHORTCODE = 'tn_buyer_cost_comparison';
const VERSION = '0.1.0';

function enqueue_assets(): void {
    $base = content_url('/mu-plugins/tehnet-buyer-cost-calculator/');
    wp_enqueue_style('tn-buyer-cost', $base . 'comparison.css', [], VERSION);
    wp_enqueue_script('tn-buyer-cost', $base . 'comparison.js', [], VERSION, true);
}

function maybe_enqueue_assets(): void {
    $post = get_queried_object();
    if ($post instanceof \WP_Post && has_shortcode($post->post_content, SHORTCODE)) {
        enqueue_assets();
    }
}

function render(): string {
    // Exact, repository-owned static markup; no request parameters, attributes or stored user values.
    $path = __DIR__ . '/tehnet-buyer-cost-calculator/comparison.html';
    if (!is_readable($path)) {
        return '<p>' . esc_html('ابزار در حال حاضر در دسترس نیست. از راهنمای مقایسه هزینه استفاده کنید.') . '</p>';
    }
    $markup = file_get_contents($path);
    if ($markup === false) {
        return '<p>' . esc_html('ابزار در حال حاضر در دسترس نیست.') . '</p>';
    }
    enqueue_assets();
    return $markup;
}

add_shortcode(SHORTCODE, __NAMESPACE__ . '\\render');
add_action('wp_enqueue_scripts', __NAMESPACE__ . '\\maybe_enqueue_assets');
