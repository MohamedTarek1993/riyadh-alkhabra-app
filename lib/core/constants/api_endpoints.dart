/// WordPress REST paths.
abstract final class ApiEndpoints {
  static const String baseUrl = 'https://riyadhkhabrasc.com/wp-json/';
  static const String siteUrl = 'https://riyadhkhabrasc.com';
  static const String eventsArchiveUrl = '$siteUrl/events/';
  static const String eventsArchiveUrlEncoded = eventsArchiveUrl;
  static const String eventsHeroImageUrl =
      '$siteUrl/wp-content/uploads/2026/09/b73f7c6028280f76de9a84af63aac5321f84b6af.jpg';
  static const String membershipsArchiveUrl = '$siteUrl/memberships/';
  static const String membershipsHeroImageUrl =
      '$siteUrl/wp-content/uploads/2026/09/b612d90655a38ed8bb6c1cb33f9eaaf3abe0c969.jpg';
  static const String sportsArchiveUrl = '$siteUrl/sports/';
  static const String sportsHeroImageUrl =
      '$siteUrl/wp-content/uploads/2026/09/50a0750cf1ec7a2af5a02f26d54d311e93dd63d6-web.webp';
  static const String aboutPageUrl = '$siteUrl/about-the-club/';
  static const String contactPageUrl = '$siteUrl/contact-us/';
  static const String privacyPageUrl = '$siteUrl/privacy-policy/';
  static const String surveysPageUrl = '$siteUrl/polls/';
  static const String careersPageUrl = '$siteUrl/employees/';
  static const String aboutPageSlug = 'about-the-club';
  static const String contactPageSlug = 'contact-us';
  static const int aboutPageId = 53;
  static const int contactPageId = 29;
  static const String aboutHeroImageUrl =
      '$siteUrl/wp-content/uploads/2026/09/fef433de3e404620d1b7e94f29b2018392944a94-web.webp';
  static const String homeHeroImageUrl =
      '$siteUrl/wp-content/uploads/2026/09/bfc7c32362c72e9ac02bfdf85b6c43f448d86cc4-web.webp';
  static const String homeHeroImageUrlAlt =
      '$siteUrl/wp-content/uploads/2026/09/d92a266f5fdb7b2304c16fefac5fd584d5bc95e4.jpg';

  static const String posts = 'wp/v2/posts';
  static const String categories = 'wp/v2/categories';
  static const String pages = 'wp/v2/pages';
  static const String media = 'wp/v2/media';
  static const String events = 'wp/v2/events';
  static const String members = 'wp/v2/members';
  static const String membersTax = 'wp/v2/members_tax';
  static const String products = 'wp/v2/products';
  static const String jobs = 'wp/v2/jobs';
  static const String appSettings = 'aljawaa/v1/settings';
  static const String appForms = 'aljawaa/v1/forms';
  static const String appSubmissions = 'aljawaa/v1/submissions';
  static const String adminAjaxUrl = '$siteUrl/wp-admin/admin-ajax.php';
}
