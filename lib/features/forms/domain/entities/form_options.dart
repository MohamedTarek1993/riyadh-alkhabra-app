import 'package:equatable/equatable.dart';

class FormOptions extends Equatable {
  const FormOptions({
    required this.lang,
    required this.contactSubjects,
    required this.membershipTypes,
    required this.jobTitles,
    required this.experienceLevels,
    required this.surveyRatings,
    required this.surveyFavorites,
  });

  final String lang;
  final List<String> contactSubjects;
  final List<String> membershipTypes;
  final List<String> jobTitles;
  final List<String> experienceLevels;
  final List<String> surveyRatings;
  final List<String> surveyFavorites;

  factory FormOptions.fromJson(Map<String, dynamic> json) {
    List<String> lines(String key) {
      final Object? value = json[key];
      if (value is! List) {
        return const [];
      }
      return value
          .whereType<String>()
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList();
    }

    final FormOptions fallback = FormOptions.fallback(
      json['lang'] == 'en' ? 'en' : 'ar',
    );
    List<String> orFallback(String key, List<String> local) {
      final List<String> remote = lines(key);
      return remote.isEmpty ? local : remote;
    }

    return FormOptions(
      lang: fallback.lang,
      contactSubjects: orFallback('contact_subjects', fallback.contactSubjects),
      membershipTypes: orFallback('membership_types', fallback.membershipTypes),
      jobTitles: orFallback('job_titles', fallback.jobTitles),
      experienceLevels: orFallback(
        'experience_levels',
        fallback.experienceLevels,
      ),
      surveyRatings: orFallback('survey_ratings', fallback.surveyRatings),
      surveyFavorites: orFallback(
        'survey_favorites',
        fallback.surveyFavorites,
      ),
    );
  }

  factory FormOptions.fallback(String lang) {
    if (lang == 'en') {
      return const FormOptions(
        lang: 'en',
        contactSubjects: [
          'General inquiry',
          'General services',
          'Sports affairs',
          'Academy and talents',
          'Store and products',
          'Events and booking',
          'Human resources',
        ],
        membershipTypes: [
          'Fan membership — 150 SAR / year',
          'Elite membership',
          'Family membership — 900 SAR / year',
          'Basic membership',
          'Bronze membership',
          'Silver membership',
          'Gold membership',
        ],
        jobTitles: ['Youth team coach'],
        experienceLevels: [
          'Less than a year',
          '1 to 3 years',
          '3 to 5 years',
          'More than 5 years',
        ],
        surveyRatings: ['Excellent', 'Very good', 'Good', 'Fair', 'Poor'],
        surveyFavorites: [
          'Sporting performance',
          'Events and fans',
          'Facilities and services',
          'Memberships',
          'Contact with the club',
        ],
      );
    }

    return const FormOptions(
      lang: 'ar',
      contactSubjects: [
        'استفسار عام',
        'الخدمة العامة',
        'الشؤون الرياضية',
        'الأكاديمية والمواهب',
        'المتجر والمنتجات',
        'الفعاليات والحجز',
        'الموارد البشرية',
      ],
      membershipTypes: [
        'عضوية المشجع — 150 ريال سنوياً',
        'عضوية النخبة',
        'عضوية العائلة — 900 ريال سنوياً',
        'العضوية الأساسية',
        'العضوية البرونزية',
        'العضوية الفضية',
        'العضوية الذهبية',
      ],
      jobTitles: ['مدرب فريق الناشئين'],
      experienceLevels: [
        'أقل من سنة',
        'من سنة إلى 3 سنوات',
        'من 3 إلى 5 سنوات',
        'أكثر من 5 سنوات',
      ],
      surveyRatings: ['ممتاز', 'جيد جداً', 'جيد', 'مقبول', 'ضعيف'],
      surveyFavorites: [
        'الأداء الرياضي',
        'الفعاليات والجماهير',
        'المرافق والخدمات',
        'العضويات',
        'التواصل مع النادي',
      ],
    );
  }

  @override
  List<Object?> get props => [
    lang,
    contactSubjects,
    membershipTypes,
    jobTitles,
    experienceLevels,
    surveyRatings,
    surveyFavorites,
  ];
}
