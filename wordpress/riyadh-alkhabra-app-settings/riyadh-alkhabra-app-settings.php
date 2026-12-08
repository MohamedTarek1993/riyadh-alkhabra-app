<?php
/**
 * Plugin Name: إعدادات تطبيق نادي رياض الخبراء | Riyadh Alkhabra App Settings
 * Description: إعدادات تطبيق نادي رياض الخبراء (RIYADH ALKHABRA) — حقول ثنائية اللغة وREST API للتطبيق.
 * Version: 1.3.0
 * Author: نادي رياض الخبراء | RIYADH ALKHABRA
 * Author URI: https://riyadhkhabrasc.com
 * Text Domain: riyadh-alkhabra-app
 * Requires at least: 6.0
 * Requires PHP: 7.4
 */

if (!defined('ABSPATH')) {
    exit;
}

define('ALJAWAA_APP_OPTION_KEY', 'aljawaa_app_settings');
define('ALJAWAA_APP_VERSION', '1.3.0');
define('ALJAWAA_APP_NOTIFY_EMAIL_KEY', 'aljawaa_app_notify_email');

/**
 * Default bilingual static fields used by the Flutter app.
 */
function aljawaa_app_default_settings() {
    return array(
        'ar' => array(
            'hero_badge'            => 'رياض الخبراء',
            'hero_title'            => 'إرث رياضي يمتد لعقود من الإنجاز',
            'hero_body'             => 'منذ تأسيسه، ظل نادي رياض الخبراء منارة رياضية واجتماعية في المنطقة، يحتضن المواهب ويصقل الأبطال ويسهم في بناء مجتمع صحي ومتماسك.',
            'stats_years_label'     => 'سنة من العطاء',
            'stats_clients_label'   => 'عميل سعيد',
            'sports_section_title'  => 'الألعاب والفرق الرياضية',
            'sports_section_body'   => 'يضم النادي نخبة من الألعاب الرياضية بفرقها المختلفة',
            'contact_section_title' => 'تواصل معنا',
            'contact_address'       => 'المملكة العربية السعودية - محافظة رياض الخبراء - طريق الملك فهد',
            'contact_phone'         => '+966 53 525 5592',
            'contact_email'         => 'info@riyadhkhabrasc.com',
            'contact_hours'         => 'الأحد - الخميس، 8 صباحاً - 6 مساءً',
            'membership_1_title'    => 'العضوية الأساسية',
            'membership_1_price'    => '150 ريال / سنوياً',
            'membership_1_perks'    => "الدخول المجاني للمباريات المحلية\nالنشرة الإخبارية الحصرية",
            'membership_2_title'    => 'العضوية البرونزية',
            'membership_2_price'    => '150 ريال / سنوياً',
            'membership_2_perks'    => "خصم 10% على المتجر الرسمي\nأولوية حجز الفعاليات",
            'membership_3_title'    => 'العضوية الفضية',
            'membership_3_price'    => '150 ريال / سنوياً',
            'membership_3_perks'    => "الدخول المجاني للمباريات المحلية\nخصم 10% على المتجر الرسمي",
            'membership_4_title'    => 'العضوية الذهبية',
            'membership_4_price'    => '150 ريال / سنوياً',
            'membership_4_perks'    => "الدخول المجاني للمباريات المحلية\nخصم 10% على المتجر الرسمي\nالنشرة الإخبارية الحصرية\nأولوية حجز الفعاليات",
            'team_1_title'          => 'كرة القدم',
            'team_1_subtitle'       => '4 فرق',
            'team_2_title'          => 'الألعاب الجماعية',
            'team_2_subtitle'       => 'عدة فرق',
            'team_3_title'          => 'الألعاب الفردية',
            'team_3_subtitle'       => 'مواهب واعدة',
            'team_4_title'          => 'الناشئين',
            'team_4_subtitle'       => 'أكاديمية النادي',
            'contact_subjects'      => "استفسار عام\nالخدمة العامة\nالشؤون الرياضية\nالأكاديمية والمواهب\nالمتجر والمنتجات\nالفعاليات والحجز\nالموارد البشرية",
            'membership_types'      => "عضوية المشجع — 150 ريال سنوياً\nعضوية النخبة\nعضوية العائلة — 900 ريال سنوياً\nالعضوية الأساسية\nالعضوية البرونزية\nالعضوية الفضية\nالعضوية الذهبية",
            'job_titles'            => "مدرب فريق الناشئين",
            'experience_levels'     => "أقل من سنة\nمن سنة إلى 3 سنوات\nمن 3 إلى 5 سنوات\nأكثر من 5 سنوات",
            'survey_ratings'        => "ممتاز\nجيد جداً\nجيد\nمقبول\nضعيف",
            'survey_favorites'      => "الأداء الرياضي\nالفعاليات والجماهير\nالمرافق والخدمات\nالعضويات\nالتواصل مع النادي",
        ),
        'en' => array(
            'hero_badge'            => 'Riyadh Alkhabra',
            'hero_title'            => 'A sporting legacy spanning decades',
            'hero_body'             => 'Since its founding, Riyadh Alkhabra Club has remained a sporting and social beacon, nurturing talent and building a healthy community.',
            'stats_years_label'     => 'Years of giving',
            'stats_clients_label'   => 'Happy clients',
            'sports_section_title'  => 'Sports & Teams',
            'sports_section_body'   => 'The club hosts elite teams across multiple sports',
            'contact_section_title' => 'Contact Us',
            'contact_address'       => 'Kingdom of Saudi Arabia - Riyadh Alkhabra - King Fahd Road',
            'contact_phone'         => '+966 53 525 5592',
            'contact_email'         => 'info@riyadhkhabrasc.com',
            'contact_hours'         => 'Sunday - Thursday, 8 AM - 6 PM',
            'membership_1_title'    => 'Basic Membership',
            'membership_1_price'    => '150 SAR / year',
            'membership_1_perks'    => "Free entry to local matches\nExclusive newsletter",
            'membership_2_title'    => 'Bronze Membership',
            'membership_2_price'    => '150 SAR / year',
            'membership_2_perks'    => "10% store discount\nPriority event booking",
            'membership_3_title'    => 'Silver Membership',
            'membership_3_price'    => '150 SAR / year',
            'membership_3_perks'    => "Free entry to local matches\n10% store discount",
            'membership_4_title'    => 'Gold Membership',
            'membership_4_price'    => '150 SAR / year',
            'membership_4_perks'    => "Free entry to local matches\n10% store discount\nExclusive newsletter\nPriority event booking",
            'team_1_title'          => 'Football',
            'team_1_subtitle'       => '4 teams',
            'team_2_title'          => 'Team sports',
            'team_2_subtitle'       => 'Multiple teams',
            'team_3_title'          => 'Individual sports',
            'team_3_subtitle'       => 'Rising talents',
            'team_4_title'          => 'Youth',
            'team_4_subtitle'       => 'Club academy',
            'contact_subjects'      => "General inquiry\nGeneral services\nSports affairs\nAcademy and talents\nStore and products\nEvents and booking\nHuman resources",
            'membership_types'      => "Fan membership — 150 SAR / year\nElite membership\nFamily membership — 900 SAR / year\nBasic membership\nBronze membership\nSilver membership\nGold membership",
            'job_titles'            => "Youth team coach",
            'experience_levels'     => "Less than a year\n1 to 3 years\n3 to 5 years\nMore than 5 years",
            'survey_ratings'        => "Excellent\nVery good\nGood\nFair\nPoor",
            'survey_favorites'      => "Sporting performance\nEvents and fans\nFacilities and services\nMemberships\nContact with the club",
        ),
    );
}

function aljawaa_app_field_labels() {
    return array(
        'hero_badge'            => array('ar' => 'شارة البطل', 'en' => 'Hero badge'),
        'hero_title'            => array('ar' => 'عنوان البطل', 'en' => 'Hero title'),
        'hero_body'             => array('ar' => 'نص البطل', 'en' => 'Hero body'),
        'stats_years_label'     => array('ar' => 'تسمية إحصاء السنوات', 'en' => 'Years stat label'),
        'stats_clients_label'   => array('ar' => 'تسمية إحصاء العملاء', 'en' => 'Clients stat label'),
        'sports_section_title'  => array('ar' => 'عنوان قسم الألعاب', 'en' => 'Sports section title'),
        'sports_section_body'   => array('ar' => 'وصف قسم الألعاب', 'en' => 'Sports section body'),
        'contact_section_title' => array('ar' => 'عنوان التواصل', 'en' => 'Contact section title'),
        'contact_address'       => array('ar' => 'العنوان', 'en' => 'Address'),
        'contact_phone'         => array('ar' => 'الهاتف', 'en' => 'Phone'),
        'contact_email'         => array('ar' => 'البريد', 'en' => 'Email'),
        'contact_hours'         => array('ar' => 'ساعات العمل', 'en' => 'Working hours'),
        'membership_1_title'    => array('ar' => 'عضوية 1 - العنوان', 'en' => 'Membership 1 title'),
        'membership_1_price'    => array('ar' => 'عضوية 1 - السعر', 'en' => 'Membership 1 price'),
        'membership_1_perks'    => array('ar' => 'عضوية 1 - المزايا (سطر لكل ميزة)', 'en' => 'Membership 1 perks (one per line)'),
        'membership_2_title'    => array('ar' => 'عضوية 2 - العنوان', 'en' => 'Membership 2 title'),
        'membership_2_price'    => array('ar' => 'عضوية 2 - السعر', 'en' => 'Membership 2 price'),
        'membership_2_perks'    => array('ar' => 'عضوية 2 - المزايا', 'en' => 'Membership 2 perks'),
        'membership_3_title'    => array('ar' => 'عضوية 3 - العنوان', 'en' => 'Membership 3 title'),
        'membership_3_price'    => array('ar' => 'عضوية 3 - السعر', 'en' => 'Membership 3 price'),
        'membership_3_perks'    => array('ar' => 'عضوية 3 - المزايا', 'en' => 'Membership 3 perks'),
        'membership_4_title'    => array('ar' => 'عضوية 4 - العنوان', 'en' => 'Membership 4 title'),
        'membership_4_price'    => array('ar' => 'عضوية 4 - السعر', 'en' => 'Membership 4 price'),
        'membership_4_perks'    => array('ar' => 'عضوية 4 - المزايا', 'en' => 'Membership 4 perks'),
        'team_1_title'          => array('ar' => 'فريق 1 - العنوان', 'en' => 'Team 1 title'),
        'team_1_subtitle'       => array('ar' => 'فريق 1 - الوصف', 'en' => 'Team 1 subtitle'),
        'team_2_title'          => array('ar' => 'فريق 2 - العنوان', 'en' => 'Team 2 title'),
        'team_2_subtitle'       => array('ar' => 'فريق 2 - الوصف', 'en' => 'Team 2 subtitle'),
        'team_3_title'          => array('ar' => 'فريق 3 - العنوان', 'en' => 'Team 3 title'),
        'team_3_subtitle'       => array('ar' => 'فريق 3 - الوصف', 'en' => 'Team 3 subtitle'),
        'team_4_title'          => array('ar' => 'فريق 4 - العنوان', 'en' => 'Team 4 title'),
        'team_4_subtitle'       => array('ar' => 'فريق 4 - الوصف', 'en' => 'Team 4 subtitle'),
        'contact_subjects'      => array('ar' => 'مواضيع التواصل (سطر لكل خيار)', 'en' => 'Contact subjects (one per line)'),
        'membership_types'      => array('ar' => 'أنواع العضوية (سطر لكل خيار)', 'en' => 'Membership types (one per line)'),
        'job_titles'            => array('ar' => 'الوظائف في نموذج التقديم (سطر لكل خيار)', 'en' => 'Job titles (one per line)'),
        'experience_levels'     => array('ar' => 'سنوات الخبرة (سطر لكل خيار)', 'en' => 'Experience levels (one per line)'),
        'survey_ratings'        => array('ar' => 'تقييم الاستطلاع (سطر لكل خيار)', 'en' => 'Survey ratings (one per line)'),
        'survey_favorites'      => array('ar' => 'أكثر ما يعجب الجمهور (سطر لكل خيار)', 'en' => 'Survey favorites (one per line)'),
    );
}

function aljawaa_app_textarea_fields() {
    return array(
        'hero_body',
        'membership_1_perks',
        'membership_2_perks',
        'membership_3_perks',
        'membership_4_perks',
        'contact_subjects',
        'membership_types',
        'job_titles',
        'experience_levels',
        'survey_ratings',
        'survey_favorites',
    );
}

function aljawaa_app_get_settings() {
    $stored   = get_option(ALJAWAA_APP_OPTION_KEY, array());
    $defaults = aljawaa_app_default_settings();

    return array(
        'ar' => wp_parse_args(isset($stored['ar']) ? $stored['ar'] : array(), $defaults['ar']),
        'en' => wp_parse_args(isset($stored['en']) ? $stored['en'] : array(), $defaults['en']),
    );
}

function aljawaa_app_get_lang_settings($lang = 'ar') {
    $lang     = ($lang === 'en') ? 'en' : 'ar';
    $settings = aljawaa_app_get_settings();
    return $settings[$lang];
}

register_activation_hook(__FILE__, function () {
    if (false === get_option(ALJAWAA_APP_OPTION_KEY)) {
        add_option(ALJAWAA_APP_OPTION_KEY, aljawaa_app_default_settings());
    }
});

add_action('admin_menu', function () {
    add_menu_page(
        'إعدادات تطبيق نادي رياض الخبراء',
        'نادي رياض الخبراء',
        'manage_options',
        'aljawaa-app-settings',
        'aljawaa_app_render_settings_page',
        'dashicons-smartphone',
        58
    );
});

add_action('admin_init', function () {
    register_setting('aljawaa_app_settings_group', ALJAWAA_APP_OPTION_KEY, array(
        'type'              => 'array',
        'sanitize_callback' => 'aljawaa_app_sanitize_settings',
        'default'           => aljawaa_app_default_settings(),
    ));

    register_setting('aljawaa_app_settings_group', ALJAWAA_APP_NOTIFY_EMAIL_KEY, array(
        'type'              => 'string',
        'sanitize_callback' => 'sanitize_email',
        'default'           => 'info@riyadhkhabrasc.com',
    ));
});

function aljawaa_app_sanitize_settings($input) {
    $defaults = aljawaa_app_default_settings();
    $output   = array('ar' => array(), 'en' => array());
    $labels   = aljawaa_app_field_labels();

    foreach (array('ar', 'en') as $lang) {
        foreach (array_keys($labels) as $key) {
            $raw = isset($input[$lang][$key]) ? $input[$lang][$key] : $defaults[$lang][$key];
            $output[$lang][$key] = sanitize_textarea_field(wp_unslash($raw));
        }
    }

    return $output;
}

function aljawaa_app_render_settings_page() {
    if (!current_user_can('manage_options')) {
        return;
    }

    $settings = aljawaa_app_get_settings();
    $labels   = aljawaa_app_field_labels();
    $textareas = aljawaa_app_textarea_fields();
    $active   = isset($_GET['lang_tab']) && $_GET['lang_tab'] === 'en' ? 'en' : 'ar';
    ?>
    <div class="wrap" dir="rtl">
        <h1>إعدادات تطبيق نادي رياض الخبراء | Riyadh Alkhabra App Settings</h1>
        <p>
            عدّل الحقول الثابتة بالعربية والإنجليزية. التطبيق يقرأها من:
            <code>/wp-json/aljawaa/v1/settings?lang=ar</code>
            أو
            <code>?lang=en</code>
            . طلبات النماذج من التطبيق تُحفظ في
            <a href="<?php echo esc_url(admin_url('admin.php?page=aljawaa-app-submissions')); ?>">طلبات النماذج</a>
            ويُرسل نسخة إلى البريد أدناه.
        </p>

        <h2 class="nav-tab-wrapper">
            <a class="nav-tab <?php echo $active === 'ar' ? 'nav-tab-active' : ''; ?>"
               href="<?php echo esc_url(admin_url('admin.php?page=aljawaa-app-settings&lang_tab=ar')); ?>">العربية</a>
            <a class="nav-tab <?php echo $active === 'en' ? 'nav-tab-active' : ''; ?>"
               href="<?php echo esc_url(admin_url('admin.php?page=aljawaa-app-settings&lang_tab=en')); ?>">English</a>
        </h2>

        <form method="post" action="options.php">
            <?php settings_fields('aljawaa_app_settings_group'); ?>

            <table class="form-table" role="presentation">
                <tr>
                    <th scope="row">
                        <label for="aljawaa_notify_email">بريد استلام الطلبات</label>
                    </th>
                    <td>
                        <input
                            type="email"
                            id="aljawaa_notify_email"
                            name="<?php echo esc_attr(ALJAWAA_APP_NOTIFY_EMAIL_KEY); ?>"
                            value="<?php echo esc_attr(get_option(ALJAWAA_APP_NOTIFY_EMAIL_KEY, 'info@riyadhkhabrasc.com')); ?>"
                            class="regular-text"
                        />
                        <p class="description">كل نموذج من التطبيق يُرسل إلى هذا البريد ويظهر في طلبات النماذج.</p>
                    </td>
                </tr>
            </table>

            <?php foreach (array('ar', 'en') as $lang) : ?>
                <?php if ($active === $lang) : ?>
                    <div <?php echo $lang === 'en' ? 'dir="ltr"' : 'dir="rtl"'; ?>>
                        <table class="form-table" role="presentation">
                            <?php foreach ($labels as $key => $label_pair) : ?>
                                <tr>
                                    <th scope="row">
                                        <label for="aljawaa_<?php echo esc_attr($lang . '_' . $key); ?>">
                                            <?php echo esc_html($label_pair[$lang]); ?>
                                        </label>
                                    </th>
                                    <td>
                                        <?php if (in_array($key, $textareas, true)) : ?>
                                            <textarea
                                                id="aljawaa_<?php echo esc_attr($lang . '_' . $key); ?>"
                                                name="<?php echo esc_attr(ALJAWAA_APP_OPTION_KEY . '[' . $lang . '][' . $key . ']'); ?>"
                                                rows="4"
                                                class="large-text"
                                            ><?php echo esc_textarea($settings[$lang][$key]); ?></textarea>
                                        <?php else : ?>
                                            <input
                                                type="text"
                                                id="aljawaa_<?php echo esc_attr($lang . '_' . $key); ?>"
                                                name="<?php echo esc_attr(ALJAWAA_APP_OPTION_KEY . '[' . $lang . '][' . $key . ']'); ?>"
                                                value="<?php echo esc_attr($settings[$lang][$key]); ?>"
                                                class="regular-text"
                                            />
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </table>
                    </div>
                <?php else : ?>
                    <?php foreach ($labels as $key => $label_pair) : ?>
                        <input
                            type="hidden"
                            name="<?php echo esc_attr(ALJAWAA_APP_OPTION_KEY . '[' . $lang . '][' . $key . ']'); ?>"
                            value="<?php echo esc_attr($settings[$lang][$key]); ?>"
                        />
                    <?php endforeach; ?>
                <?php endif; ?>
            <?php endforeach; ?>

            <?php submit_button('حفظ الإعدادات | Save Settings'); ?>
        </form>
    </div>
    <?php
}

add_action('rest_api_init', function () {
    register_rest_route('aljawaa/v1', '/settings', array(
        'methods'             => 'GET',
        'callback'            => 'aljawaa_app_rest_settings',
        'permission_callback' => '__return_true',
        'args'                => array(
            'lang' => array(
                'required' => false,
                'default'  => 'ar',
                'type'     => 'string',
            ),
        ),
    ));
});

function aljawaa_app_rest_settings(WP_REST_Request $request) {
    $lang = sanitize_text_field($request->get_param('lang'));
    $lang = ($lang === 'en') ? 'en' : 'ar';
    $data = aljawaa_app_get_lang_settings($lang);

    // Structured payload for Flutter.
    $memberships = array();
    for ($i = 1; $i <= 4; $i++) {
        $perks_raw = isset($data["membership_{$i}_perks"]) ? $data["membership_{$i}_perks"] : '';
        $perks     = array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', $perks_raw))));
        $memberships[] = array(
            'title'       => $data["membership_{$i}_title"],
            'price_label' => $data["membership_{$i}_price"],
            'perks'       => $perks,
            'highlighted' => $i === 4,
        );
    }

    $teams = array();
    $icons = array('soccer', 'groups', 'person', 'school');
    for ($i = 1; $i <= 4; $i++) {
        $teams[] = array(
            'title'    => $data["team_{$i}_title"],
            'subtitle' => $data["team_{$i}_subtitle"],
            'icon'     => $icons[$i - 1],
        );
    }

    return rest_ensure_response(array(
        'lang'  => $lang,
        'hero'  => array(
            'badge' => $data['hero_badge'],
            'title' => $data['hero_title'],
            'body'  => $data['hero_body'],
        ),
        'stats' => array(
            'years_label'   => $data['stats_years_label'],
            'clients_label' => $data['stats_clients_label'],
        ),
        'sports' => array(
            'title' => $data['sports_section_title'],
            'body'  => $data['sports_section_body'],
            'teams' => $teams,
        ),
        'memberships' => $memberships,
        'contact' => array(
            'section_title' => $data['contact_section_title'],
            'address'       => $data['contact_address'],
            'phone'         => $data['contact_phone'],
            'email'         => $data['contact_email'],
            'hours'         => $data['contact_hours'],
        ),
        'raw' => $data,
    ));
}

require_once __DIR__ . '/includes/submissions.php';
