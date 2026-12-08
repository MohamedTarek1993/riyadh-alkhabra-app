<?php
/**
 * App form submissions: custom table, REST, email, and dashboard list.
 */

if (!defined('ABSPATH')) {
    exit;
}

define('ALJAWAA_APP_DB_VERSION', '1.3.0');

function aljawaa_app_submissions_table() {
    global $wpdb;
    return $wpdb->prefix . 'aljawaa_submissions';
}

function aljawaa_app_form_types() {
    return array(
        'contact'    => array('ar' => 'تواصل معنا', 'en' => 'Contact us'),
        'membership' => array('ar' => 'تسجيل عضوية', 'en' => 'Membership registration'),
        'newsletter' => array('ar' => 'اشتراك التنبيهات', 'en' => 'Alerts subscription'),
        'survey'     => array('ar' => 'استطلاع الجماهير', 'en' => 'Fan survey'),
        'job'        => array('ar' => 'تقديم عمل', 'en' => 'Job application'),
    );
}

function aljawaa_app_form_fields() {
    return array(
        'contact' => array(
            'full_name' => array('required' => true, 'label' => array('ar' => 'الاسم الكامل', 'en' => 'Full name')),
            'email'     => array('required' => true, 'label' => array('ar' => 'البريد الإلكتروني', 'en' => 'Email'), 'email' => true),
            'phone'     => array('required' => true, 'label' => array('ar' => 'رقم الهاتف', 'en' => 'Phone')),
            'subject'   => array('required' => true, 'label' => array('ar' => 'الموضوع', 'en' => 'Subject')),
            'message'   => array('required' => true, 'label' => array('ar' => 'الرسالة', 'en' => 'Message'), 'long' => true),
        ),
        'membership' => array(
            'full_name'        => array('required' => true, 'label' => array('ar' => 'الاسم الكامل', 'en' => 'Full name')),
            'national_id'      => array('required' => true, 'label' => array('ar' => 'رقم الهوية', 'en' => 'National ID')),
            'email'            => array('required' => true, 'label' => array('ar' => 'البريد الإلكتروني', 'en' => 'Email'), 'email' => true),
            'phone'            => array('required' => true, 'label' => array('ar' => 'رقم الجوال', 'en' => 'Mobile')),
            'membership_type'  => array('required' => true, 'label' => array('ar' => 'نوع العضوية', 'en' => 'Membership type')),
            'birth_date'       => array('required' => true, 'label' => array('ar' => 'تاريخ الميلاد', 'en' => 'Date of birth')),
            'notes'            => array('required' => false, 'label' => array('ar' => 'ملاحظات', 'en' => 'Notes'), 'long' => true),
        ),
        'newsletter' => array(
            'email' => array('required' => true, 'label' => array('ar' => 'البريد الإلكتروني', 'en' => 'Email'), 'email' => true),
        ),
        'survey' => array(
            'name'         => array('required' => false, 'label' => array('ar' => 'الاسم', 'en' => 'Name')),
            'email'        => array('required' => true, 'label' => array('ar' => 'البريد الإلكتروني', 'en' => 'Email'), 'email' => true),
            'satisfaction' => array('required' => true, 'label' => array('ar' => 'مدى الرضا', 'en' => 'Satisfaction')),
            'favorite'     => array('required' => true, 'label' => array('ar' => 'أكثر ما يعجبك', 'en' => 'What you like most')),
            'improvement'  => array('required' => true, 'label' => array('ar' => 'ما الذي تود تحسينه', 'en' => 'What to improve'), 'long' => true),
        ),
        'job' => array(
            'full_name'  => array('required' => true, 'label' => array('ar' => 'الاسم الكامل', 'en' => 'Full name')),
            'email'      => array('required' => true, 'label' => array('ar' => 'البريد الإلكتروني', 'en' => 'Email'), 'email' => true),
            'phone'      => array('required' => true, 'label' => array('ar' => 'رقم الهاتف', 'en' => 'Phone')),
            'job_title'  => array('required' => true, 'label' => array('ar' => 'الوظيفة المطلوبة', 'en' => 'Desired role')),
            'experience' => array('required' => true, 'label' => array('ar' => 'سنوات الخبرة', 'en' => 'Years of experience')),
            'about'      => array('required' => true, 'label' => array('ar' => 'نبذة عنك', 'en' => 'About you'), 'long' => true),
        ),
    );
}

function aljawaa_app_lines($text) {
    $parts = preg_split('/\r\n|\r|\n/', (string) $text);
    $lines = array();
    foreach ($parts as $part) {
        $part = trim(sanitize_text_field($part));
        if ($part !== '') {
            $lines[] = $part;
        }
    }
    return array_values($lines);
}

function aljawaa_app_install_submissions_table() {
    global $wpdb;
    $table   = aljawaa_app_submissions_table();
    $charset = $wpdb->get_charset_collate();
    $sql     = "CREATE TABLE {$table} (
        id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
        form_type varchar(40) NOT NULL,
        submitter_name varchar(190) NOT NULL DEFAULT '',
        submitter_email varchar(190) NOT NULL DEFAULT '',
        payload longtext NOT NULL,
        status varchar(20) NOT NULL DEFAULT 'new',
        lang varchar(8) NOT NULL DEFAULT 'ar',
        created_at datetime NOT NULL,
        PRIMARY KEY  (id),
        KEY form_type (form_type),
        KEY status (status),
        KEY created_at (created_at)
    ) {$charset};";

    require_once ABSPATH . 'wp-admin/includes/upgrade.php';
    dbDelta($sql);
    update_option('aljawaa_app_db_version', ALJAWAA_APP_DB_VERSION);
}

add_action('plugins_loaded', function () {
    if (get_option('aljawaa_app_db_version') !== ALJAWAA_APP_DB_VERSION) {
        aljawaa_app_install_submissions_table();
    }
});

register_activation_hook(dirname(__DIR__) . '/riyadh-alkhabra-app-settings.php', 'aljawaa_app_install_submissions_table');

function aljawaa_app_notify_recipient() {
    $custom = sanitize_email((string) get_option(ALJAWAA_APP_NOTIFY_EMAIL_KEY, ''));
    if ($custom !== '' && is_email($custom)) {
        return $custom;
    }

    $settings = aljawaa_app_get_lang_settings('ar');
    $contact  = isset($settings['contact_email']) ? sanitize_email($settings['contact_email']) : '';
    if ($contact !== '' && is_email($contact)) {
        return $contact;
    }

    return sanitize_email((string) get_option('admin_email'));
}

function aljawaa_app_client_ip() {
    $keys = array('HTTP_CF_CONNECTING_IP', 'HTTP_X_FORWARDED_FOR', 'REMOTE_ADDR');
    foreach ($keys as $key) {
        if (empty($_SERVER[$key])) {
            continue;
        }
        $raw = sanitize_text_field(wp_unslash($_SERVER[$key]));
        $ip  = trim(explode(',', $raw)[0]);
        if (filter_var($ip, FILTER_VALIDATE_IP)) {
            return $ip;
        }
    }
    return '0.0.0.0';
}

function aljawaa_app_rate_limit_ok() {
    $key   = 'aljawaa_form_' . md5(aljawaa_app_client_ip());
    $count = (int) get_transient($key);
    if ($count >= 12) {
        return false;
    }
    set_transient($key, $count + 1, HOUR_IN_SECONDS);
    return true;
}

add_action('rest_api_init', function () {
    register_rest_route('aljawaa/v1', '/forms', array(
        'methods'             => 'GET',
        'callback'            => 'aljawaa_app_rest_forms',
        'permission_callback' => '__return_true',
        'args'                => array(
            'lang' => array(
                'required' => false,
                'default'  => 'ar',
                'type'     => 'string',
            ),
        ),
    ));

    register_rest_route('aljawaa/v1', '/submissions', array(
        'methods'             => 'POST',
        'callback'            => 'aljawaa_app_rest_submit',
        'permission_callback' => '__return_true',
    ));
});

function aljawaa_app_rest_forms(WP_REST_Request $request) {
    $lang = sanitize_text_field((string) $request->get_param('lang'));
    $lang = ($lang === 'en') ? 'en' : 'ar';
    $data = aljawaa_app_get_lang_settings($lang);

    return rest_ensure_response(array(
        'lang'              => $lang,
        'contact_subjects'  => aljawaa_app_lines($data['contact_subjects'] ?? ''),
        'membership_types'  => aljawaa_app_lines($data['membership_types'] ?? ''),
        'job_titles'        => aljawaa_app_lines($data['job_titles'] ?? ''),
        'experience_levels' => aljawaa_app_lines($data['experience_levels'] ?? ''),
        'survey_ratings'    => aljawaa_app_lines($data['survey_ratings'] ?? ''),
        'survey_favorites'  => aljawaa_app_lines($data['survey_favorites'] ?? ''),
    ));
}

function aljawaa_app_rest_submit(WP_REST_Request $request) {
    $params = $request->get_json_params();
    if (!is_array($params)) {
        $params = $request->get_body_params();
    }

    if (!empty($params['website'])) {
        return rest_ensure_response(array('success' => true, 'id' => 0));
    }

    if (!aljawaa_app_rate_limit_ok()) {
        return new WP_Error('aljawaa_rate_limit', 'طلبات كثيرة، حاول بعد قليل.', array('status' => 429));
    }

    $form_type = isset($params['form_type']) ? sanitize_key($params['form_type']) : '';
    $schemas   = aljawaa_app_form_fields();
    if (!isset($schemas[$form_type])) {
        return new WP_Error('aljawaa_form_type', 'نوع النموذج غير معروف.', array('status' => 400));
    }

    $lang   = (isset($params['lang']) && $params['lang'] === 'en') ? 'en' : 'ar';
    $input  = isset($params['fields']) && is_array($params['fields']) ? $params['fields'] : array();
    $clean  = array();
    $labels = array();

    foreach ($schemas[$form_type] as $key => $rule) {
        $raw = isset($input[$key]) ? wp_unslash($input[$key]) : '';
        $raw = is_scalar($raw) ? (string) $raw : '';
        $value = !empty($rule['long']) ? sanitize_textarea_field($raw) : sanitize_text_field($raw);
        $value = trim($value);

        if (!empty($rule['required']) && $value === '') {
            $label = $rule['label'][$lang];
            return new WP_Error('aljawaa_required', sprintf('الحقل مطلوب: %s', $label), array('status' => 400));
        }

        if ($value !== '' && !empty($rule['email']) && !is_email($value)) {
            return new WP_Error('aljawaa_email', 'البريد الإلكتروني غير صالح.', array('status' => 400));
        }

        $max = !empty($rule['long']) ? 4000 : 190;
        if (function_exists('mb_strlen') && mb_strlen($value) > $max) {
            $value = mb_substr($value, 0, $max);
        } elseif (strlen($value) > $max) {
            $value = substr($value, 0, $max);
        }

        $clean[$key]  = $value;
        $labels[$key] = $rule['label']['ar'];
    }

    global $wpdb;
    $table = aljawaa_app_submissions_table();
    $name  = $clean['full_name'] ?? ($clean['name'] ?? '');
    $email = $clean['email'] ?? '';
    $now   = current_time('mysql');

    $inserted = $wpdb->insert(
        $table,
        array(
            'form_type'        => $form_type,
            'submitter_name'   => $name,
            'submitter_email'  => $email,
            'payload'          => wp_json_encode($clean, JSON_UNESCAPED_UNICODE),
            'status'           => 'new',
            'lang'             => $lang,
            'created_at'       => $now,
        ),
        array('%s', '%s', '%s', '%s', '%s', '%s', '%s')
    );

    if (!$inserted) {
        return new WP_Error('aljawaa_db', 'تعذر حفظ الطلب. حاول مرة أخرى.', array('status' => 500));
    }

    $id     = (int) $wpdb->insert_id;
    $types  = aljawaa_app_form_types();
    $title  = $types[$form_type]['ar'];
    $lines  = array(
        'وصل طلب جديد من تطبيق نادي رياض الخبراء.',
        'النوع: ' . $title,
        'رقم الطلب: ' . $id,
        'الوقت: ' . $now,
        '',
    );
    foreach ($clean as $key => $value) {
        if ($value === '') {
            continue;
        }
        $lines[] = ($labels[$key] ?? $key) . ': ' . $value;
    }
    $lines[] = '';
    $lines[] = 'عرض الطلبات: ' . admin_url('admin.php?page=aljawaa-app-submissions&submission_id=' . $id);

    $recipient = aljawaa_app_notify_recipient();
    $emailed = false;
    if ($recipient !== '') {
        $emailed = (bool) wp_mail(
            $recipient,
            sprintf('[نادي رياض الخبراء] %s #%d', $title, $id),
            implode("\n", $lines),
            array('Content-Type: text/plain; charset=UTF-8')
        );
    }

    return rest_ensure_response(array(
        'success' => true,
        'id'      => $id,
        'emailed' => $emailed,
    ));
}

add_action('admin_menu', function () {
    add_submenu_page(
        'aljawaa-app-settings',
        'طلبات النماذج',
        'طلبات النماذج',
        'manage_options',
        'aljawaa-app-submissions',
        'aljawaa_app_render_submissions_page'
    );
}, 20);

function aljawaa_app_render_submissions_page() {
    if (!current_user_can('manage_options')) {
        return;
    }

    global $wpdb;
    $table = aljawaa_app_submissions_table();
    $types = aljawaa_app_form_types();

    if (isset($_GET['aljawaa_action'], $_GET['submission_id'], $_GET['_wpnonce'])) {
        $action = sanitize_key(wp_unslash($_GET['aljawaa_action']));
        $id     = absint($_GET['submission_id']);
        if (wp_verify_nonce(sanitize_text_field(wp_unslash($_GET['_wpnonce'])), 'aljawaa_submission_' . $id)) {
            if ($action === 'read') {
                $wpdb->update($table, array('status' => 'read'), array('id' => $id), array('%s'), array('%d'));
            } elseif ($action === 'delete') {
                $wpdb->delete($table, array('id' => $id), array('%d'));
            }
        }
    }

    $filter = isset($_GET['form_type']) ? sanitize_key(wp_unslash($_GET['form_type'])) : '';
    $detail = isset($_GET['submission_id']) ? absint($_GET['submission_id']) : 0;

    echo '<div class="wrap" dir="rtl">';
    echo '<h1>طلبات النماذج | App submissions</h1>';
    echo '<p>الطلبات القادمة من التطبيق. كل طلب يُحفظ هنا ويُرسل نسخة إلى بريد الاستلام.</p>';

    if ($detail > 0) {
        $row = $wpdb->get_row($wpdb->prepare("SELECT * FROM {$table} WHERE id = %d", $detail));
        if ($row) {
            $payload = json_decode((string) $row->payload, true);
            if (!is_array($payload)) {
                $payload = array();
            }
            $schema = aljawaa_app_form_fields()[$row->form_type] ?? array();
            echo '<h2>طلب #' . esc_html((string) $row->id) . ' — ' . esc_html($types[$row->form_type]['ar'] ?? $row->form_type) . '</h2>';
            echo '<table class="widefat striped" style="max-width:820px"><tbody>';
            echo '<tr><th>الحالة</th><td>' . esc_html($row->status === 'new' ? 'جديد' : 'مقروء') . '</td></tr>';
            echo '<tr><th>التاريخ</th><td>' . esc_html($row->created_at) . '</td></tr>';
            foreach ($payload as $key => $value) {
                $label = $schema[$key]['label']['ar'] ?? $key;
                echo '<tr><th>' . esc_html($label) . '</th><td>' . nl2br(esc_html((string) $value)) . '</td></tr>';
            }
            echo '</tbody></table>';
            $read_url = wp_nonce_url(
                admin_url('admin.php?page=aljawaa-app-submissions&submission_id=' . $row->id . '&aljawaa_action=read'),
                'aljawaa_submission_' . $row->id
            );
            echo '<p><a class="button button-primary" href="' . esc_url($read_url) . '">تعليم كمقروء</a> ';
            echo '<a class="button" href="' . esc_url(admin_url('admin.php?page=aljawaa-app-submissions')) . '">كل الطلبات</a></p>';
        }
    }

    echo '<p>';
    $base = admin_url('admin.php?page=aljawaa-app-submissions');
    echo '<a class="button' . ($filter === '' ? ' button-primary' : '') . '" href="' . esc_url($base) . '">الكل</a> ';
    foreach ($types as $slug => $label) {
        $url = add_query_arg('form_type', $slug, $base);
        echo '<a class="button' . ($filter === $slug ? ' button-primary' : '') . '" href="' . esc_url($url) . '">' . esc_html($label['ar']) . '</a> ';
    }
    echo '</p>';

    if ($filter !== '' && isset($types[$filter])) {
        $rows = $wpdb->get_results($wpdb->prepare(
            "SELECT * FROM {$table} WHERE form_type = %s ORDER BY id DESC LIMIT 200",
            $filter
        ));
    } else {
        $rows = $wpdb->get_results("SELECT * FROM {$table} ORDER BY id DESC LIMIT 200");
    }

    echo '<table class="widefat striped"><thead><tr>';
    echo '<th>الرقم</th><th>النوع</th><th>الاسم</th><th>البريد</th><th>الحالة</th><th>التاريخ</th><th></th>';
    echo '</tr></thead><tbody>';

    if (empty($rows)) {
        echo '<tr><td colspan="7">لا توجد طلبات بعد.</td></tr>';
    }

    foreach ($rows as $row) {
        $view = admin_url('admin.php?page=aljawaa-app-submissions&submission_id=' . $row->id);
        $delete = wp_nonce_url(
            admin_url('admin.php?page=aljawaa-app-submissions&submission_id=' . $row->id . '&aljawaa_action=delete'),
            'aljawaa_submission_' . $row->id
        );
        echo '<tr>';
        echo '<td>' . esc_html((string) $row->id) . '</td>';
        echo '<td>' . esc_html($types[$row->form_type]['ar'] ?? $row->form_type) . '</td>';
        echo '<td>' . esc_html($row->submitter_name) . '</td>';
        echo '<td>' . esc_html($row->submitter_email) . '</td>';
        echo '<td>' . esc_html($row->status === 'new' ? 'جديد' : 'مقروء') . '</td>';
        echo '<td>' . esc_html($row->created_at) . '</td>';
        echo '<td><a href="' . esc_url($view) . '">عرض</a> | <a href="' . esc_url($delete) . '" onclick="return confirm(\'حذف هذا الطلب؟\');">حذف</a></td>';
        echo '</tr>';
    }

    echo '</tbody></table></div>';
}
