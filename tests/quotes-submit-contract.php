<?php
/** Isolated submit-path contract; no WordPress, database, network or real lead. */
define('ABSPATH', __DIR__ . '/');
require __DIR__ . '/../site/plugins/tehnet-store/includes/class-quotes.php';

final class QuoteStop extends RuntimeException {}
final class QuoteRedirect extends RuntimeException {}
final class QuoteProduct {
    public function __construct(private string $status) {}
    public function get_status(): string { return $this->status; }
}
function check_admin_referer($action) {
    $GLOBALS['events'][]='nonce';
    if (!$GLOBALS['nonce_ok']) { throw new QuoteStop('403'); }
}
function wp_unslash($v) { return is_array($v)?array_map('wp_unslash',$v):(is_string($v)?stripslashes($v):$v); }
function sanitize_text_field($v) { return trim(strip_tags($v)); }
function wp_die($message,$code) { throw new QuoteStop((string)$code); }
function wc_get_product($id) {
    $GLOBALS['events'][]='product:'.$id;
    return isset($GLOBALS['products'][$id])?new QuoteProduct($GLOBALS['products'][$id]):false;
}
function wp_insert_post($post,$error) {
    $GLOBALS['events'][]='insert';
    $GLOBALS['inserted'][]=$post;
    return 987;
}
function is_wp_error($value) { return false; }
function update_post_meta($id,$key,$value) { $GLOBALS['meta'][$key]=$value; }
function get_page_by_path($slug) { return $slug; }
function get_permalink($page) { return 'https://example.invalid/'.$page.'/'; }
function add_query_arg($key,$value,$url) { return $url.'?'.$key.'='.$value; }
function wp_safe_redirect($url) { $GLOBALS['events'][]='redirect'; throw new QuoteRedirect($url); }
final class TehNet_Store_Policy {
    public static function throttle($name,$count,$seconds) {
        $GLOBALS['events'][]='throttle';
        if ($name!=='quote'||$count!==3||$seconds!==3600) { throw new LogicException('throttle contract changed'); }
        return $GLOBALS['throttle_ok'];
    }
}
final class TehNet_Store_Recaptcha {
    public static function enforce() {
        $GLOBALS['events'][]='captcha';
        if (!$GLOBALS['captcha_ok']) { throw new QuoteStop('captcha'); }
    }
}
function run_case(array $overrides=[],array $options=[]): array {
    $_POST=array_replace(['tn_company'=>'شرکت آزمایشی','tn_contact'=>'رابط آزمایشی','tn_phone'=>'021-00000000','tn_email'=>'test@example.invalid','tn_hp'=>'','tn_notes'=>'','tn_item_product'=>['101','102','103','104','105'],'tn_item_qty'=>['3','2','1','4','5']],$overrides);
    $GLOBALS['products']=$options['products']??array_fill_keys([101,102,103,104,105],'publish');
    foreach (['nonce_ok','throttle_ok','captcha_ok'] as $key) { $GLOBALS[$key]=$options[$key]??true; }
    $GLOBALS['events']=[]; $GLOBALS['inserted']=[]; $GLOBALS['meta']=[];
    $result='unexpected';
    try { (new TehNet_Store_Quotes())->submit(); }
    catch (QuoteStop $e) { $result=$e->getMessage(); }
    catch (QuoteRedirect $e) { $result=$e->getMessage(); }
    return ['result'=>$result,'events'=>$GLOBALS['events'],'inserted'=>$GLOBALS['inserted'],'meta'=>$GLOBALS['meta']];
}
$count=0;
function check(bool $ok,string $label): void { global $count; if(!$ok) { throw new RuntimeException('FAIL: '.$label); } ++$count; echo "PASS: ".$label."\n"; }
$v=run_case();
check($v['result']==='https://example.invalid/b2b/?tn_quote=sent' && count($v['inserted'])===1 && $v['inserted'][0]['post_type']==='tn_quote' && $v['inserted'][0]['post_status']==='private','valid five-line quote creates one private simulated record and redirects');
check($v['meta']['_tn_items'] === [['product_id'=>101,'qty'=>'3'],['product_id'=>102,'qty'=>'2'],['product_id'=>103,'qty'=>'1'],['product_id'=>104,'qty'=>'4'],['product_id'=>105,'qty'=>'5']], 'stored five pairs exact');
check($v['events'] === ['nonce','throttle','captcha','product:101','product:102','product:103','product:104','product:105','insert','redirect'],'existing security checks precede product checks and persistence');
foreach ([
    ['missing quantity',['tn_item_qty'=>['3','2','','4','5']],[],'400'],
    ['orphan quantity',['tn_item_product'=>['101',''], 'tn_item_qty'=>['1','2']],[],'400'],
    ['six selected rows',['tn_item_product'=>['101','102','103','104','105','106'],'tn_item_qty'=>['1','1','1','1','1','1']],[],'400'],
    ['negative product',['tn_item_product'=>['-101'],'tn_item_qty'=>['1']],[],'400'],
    ['nonexistent product',[],['products'=>array_fill_keys([101,102,103,104],'publish')],'400'],
    ['unpublished product',[],['products'=>array_replace(array_fill_keys([101,102,103,104,105],'publish'),[105=>'draft'])],'400'],
    ['nonce failure',[],['nonce_ok'=>false],'403'],
    ['rate limit',[],['throttle_ok'=>false],'429'],
    ['honeypot',['tn_hp'=>'unexpected'],[],'400'],
    ['CAPTCHA failure',[],['captcha_ok'=>false],'captcha'],
] as [$label,$overrides,$options,$expected]) {
    $v=run_case($overrides,$options);
    check($v['result']===$expected && $v['inserted']===[] && $v['meta']===[],$label.' rejects without persistence');
}
echo "QUOTES_SUBMIT_CONTRACTS=PASSED checks=$count\n";
