import '../../domain/entities/home_feed.dart';
import '../../../memberships/data/memberships_catalog.dart';

class AppSettingsSnapshot {
  const AppSettingsSnapshot({
    required this.fromRemote,
    required this.heroBadge,
    required this.heroTitle,
    required this.heroBody,
    required this.statsYears,
    required this.statsClients,
    required this.sportsTitle,
    required this.sportsBody,
    required this.teams,
    required this.memberships,
    required this.packages,
    required this.contact,
    required this.contactTitle,
  });

  final bool fromRemote;
  final String heroBadge;
  final String heroTitle;
  final String heroBody;
  final String statsYears;
  final String statsClients;
  final String sportsTitle;
  final String sportsBody;
  final List<SportTeamItem> teams;
  final List<MembershipPlan> memberships;
  final List<MembershipPackage> packages;
  final ContactInfo contact;
  final String contactTitle;

  factory AppSettingsSnapshot.fallback() {
    return AppSettingsSnapshot(
      fromRemote: false,
      heroBadge: 'رياض الخبراء',
      heroTitle: 'إرث رياضي يمتد لعقود من الإنجاز',
      heroBody:
          'منذ تأسيسه، ظل نادي رياض الخبراء منارة رياضية واجتماعية في المنطقة، يحتضن المواهب ويصقل الأبطال ويسهم في بناء مجتمع صحي ومتماسك.',
      statsYears: 'سنة من العطاء',
      statsClients: 'عميل سعيد',
      sportsTitle: 'الألعاب والفرق الرياضية',
      sportsBody: 'يضم النادي نخبة من الألعاب الرياضية بفرقها المختلفة',
      teams: const [
        SportTeamItem(title: 'كرة القدم', subtitle: '4 فرق', icon: 'soccer'),
        SportTeamItem(
          title: 'الألعاب الجماعية',
          subtitle: 'عدة فرق',
          icon: 'groups',
        ),
        SportTeamItem(
          title: 'الألعاب الفردية',
          subtitle: 'مواهب واعدة',
          icon: 'person',
        ),
        SportTeamItem(
          title: 'الناشئين',
          subtitle: 'أكاديمية النادي',
          icon: 'school',
        ),
      ],
      memberships: const [
        MembershipPlan(
          id: 'basic',
          title: 'العضوية الأساسية',
          priceLabel: '150 ريال / سنوياً',
          perks: ['الدخول المجاني للمباريات المحلية', 'النشرة الإخبارية الحصرية'],
        ),
        MembershipPlan(
          id: 'bronze',
          title: 'العضوية البرونزية',
          priceLabel: '150 ريال / سنوياً',
          perks: ['خصم 10% على المتجر الرسمي', 'أولوية حجز الفعاليات'],
        ),
        MembershipPlan(
          id: 'silver',
          title: 'العضوية الفضية',
          priceLabel: '150 ريال / سنوياً',
          perks: ['الدخول المجاني للمباريات المحلية', 'خصم 10% على المتجر الرسمي'],
        ),
        MembershipPlan(
          id: 'gold',
          title: 'العضوية الذهبية',
          priceLabel: '150 ريال / سنوياً',
          highlighted: true,
          perks: [
            'الدخول المجاني للمباريات المحلية',
            'خصم 10% على المتجر الرسمي',
            'النشرة الإخبارية الحصرية',
            'أولوية حجز الفعاليات',
          ],
        ),
      ],
      packages: MembershipsCatalog.packages,
      contact: const ContactInfo(
        address: 'المملكة العربية السعودية - محافظة رياض الخبراء - طريق الملك فهد',
        phone: '+966 53 525 5592',
        email: 'info@riyadhkhabrasc.com',
        hours: 'الأحد - الخميس، 8 صباحاً - 6 مساءً',
      ),
      contactTitle: 'تواصل معنا',
    );
  }

  factory AppSettingsSnapshot.fromJson(Map<String, dynamic> json) {
    final AppSettingsSnapshot fallback = AppSettingsSnapshot.fallback();
    final Map<String, dynamic> hero = _map(json['hero']);
    final Map<String, dynamic> stats = _map(json['stats']);
    final Map<String, dynamic> sports = _map(json['sports']);
    final Map<String, dynamic> contact = _map(json['contact']);

    final List<SportTeamItem> teams = _list(sports['teams'])
        .map((item) {
          return SportTeamItem(
            title: _text(item['title']),
            subtitle: _text(item['subtitle']),
            icon: _text(item['icon'], fallback: 'soccer'),
          );
        })
        .where((team) => team.title.isNotEmpty)
        .toList();

    const List<String> ids = ['basic', 'bronze', 'silver', 'gold'];
    final List<Map<String, dynamic>> membershipJson = _list(json['memberships']);
    final List<MembershipPlan> memberships = [
      for (int i = 0; i < membershipJson.length; i++)
        MembershipPlan(
          id: i < ids.length ? ids[i] : 'basic',
          title: _text(membershipJson[i]['title']),
          priceLabel: _text(membershipJson[i]['price_label']),
          perks: _strings(membershipJson[i]['perks']),
          highlighted: membershipJson[i]['highlighted'] == true,
        ),
    ].where((plan) => plan.title.isNotEmpty).toList();

    return AppSettingsSnapshot(
      fromRemote: true,
      heroBadge: _text(hero['badge'], fallback: fallback.heroBadge),
      heroTitle: _text(hero['title'], fallback: fallback.heroTitle),
      heroBody: _text(hero['body'], fallback: fallback.heroBody),
      statsYears: _text(stats['years_label'], fallback: fallback.statsYears),
      statsClients: _text(
        stats['clients_label'],
        fallback: fallback.statsClients,
      ),
      sportsTitle: _text(sports['title'], fallback: fallback.sportsTitle),
      sportsBody: _text(sports['body'], fallback: fallback.sportsBody),
      teams: teams.isEmpty ? fallback.teams : teams,
      memberships: memberships.isEmpty ? fallback.memberships : memberships,
      packages: _packages(
        memberships.isEmpty ? fallback.memberships : memberships,
      ),
      contact: ContactInfo(
        address: _text(contact['address'], fallback: fallback.contact.address),
        phone: _text(contact['phone'], fallback: fallback.contact.phone),
        email: _text(contact['email'], fallback: fallback.contact.email),
        hours: _text(contact['hours'], fallback: fallback.contact.hours),
      ),
      contactTitle: _text(
        contact['section_title'],
        fallback: fallback.contactTitle,
      ),
    );
  }

  static List<MembershipPackage> _packages(List<MembershipPlan> plans) {
    return [
      for (final MembershipPlan plan in plans)
        MembershipPackage(
          id: plan.id,
          title: plan.title,
          price: _priceAmount(plan.priceLabel),
          priceUnit: _priceUnit(plan.priceLabel),
          perks: plan.perks,
          highlighted: plan.highlighted,
        ),
    ];
  }

  static String _priceAmount(String label) {
    final RegExpMatch? match = RegExp(r'\d+').firstMatch(label);
    return match?.group(0) ?? label;
  }

  static String _priceUnit(String label) {
    final RegExpMatch? match = RegExp(r'\d+').firstMatch(label);
    if (match == null) {
      return '';
    }
    return label.substring(match.end).trim();
  }

  static Map<String, dynamic> _map(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }
    return const {};
  }

  static List<Map<String, dynamic>> _list(Object? value) {
    if (value is! List) {
      return const [];
    }
    return value.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  static List<String> _strings(Object? value) {
    if (value is! List) {
      return const [];
    }
    return value
        .map((item) => item.toString().trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  static String _text(Object? value, {String fallback = ''}) {
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
    return fallback;
  }
}
