import '../../../../core/utils/html_parsers.dart';
import '../../../home/domain/entities/home_feed.dart';

abstract final class ClubPagesParser {
  static final RegExp _heroImagePattern = RegExp(
    r'background-image:url\((?:&quot;|")?(https://[^"&)]+)',
  );

  static String? heroImageUrl(String html) {
    final Match? match = _heroImagePattern.firstMatch(html);
    final String? url = match?.group(1)?.trim();
    if (url == null || url.isEmpty) {
      return null;
    }
    return url;
  }

  static ContactInfo parseContact(String html, ContactInfo fallback) {
    return ContactInfo(
      address: _valueAfterHeading(html, 'العنوان') ?? fallback.address,
      phone: _valueAfterHeading(html, 'الهاتف') ?? fallback.phone,
      email: _valueAfterHeading(html, 'البريد') ?? fallback.email,
      hours: _valueAfterHeading(html, 'ساعات العمل') ?? fallback.hours,
    );
  }

  static String? _valueAfterHeading(String html, String heading) {
    final RegExp pattern = RegExp(
      heading + r'[\s\S]{0,500}?<p[^>]*>\s*([^<]+)',
      caseSensitive: false,
    );
    final String? raw = pattern.firstMatch(html)?.group(1);
    if (raw == null) {
      return null;
    }
    final String value = HtmlParsers.stripTags(raw).trim();
    return value.isEmpty ? null : value;
  }
}
