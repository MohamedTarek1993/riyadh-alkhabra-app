import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Static membership copy from the website.
/// Replace this catalog with a WordPress plugin/options API when it is ready.
abstract final class MembershipsCatalog {
  static const List<String> sharedPerks = [
    'الدخول المجاني للمباريات المحلية',
    'خصم 10% على المتجر الرسمي',
    'النشرة الإخبارية الحصرية',
    'أولوية حجز الفعاليات',
  ];

  static const List<MembershipPackage> packages = [
    MembershipPackage(
      id: 'basic',
      title: 'العضوية الأساسية',
      price: '150',
      priceUnit: 'ريال / سنوياً',
      perks: sharedPerks,
    ),
    MembershipPackage(
      id: 'bronze',
      title: 'العضوية البرونزية',
      price: '150',
      priceUnit: 'ريال / سنوياً',
      perks: sharedPerks,
    ),
    MembershipPackage(
      id: 'silver',
      title: 'العضوية الفضية',
      price: '150',
      priceUnit: 'ريال / سنوياً',
      perks: sharedPerks,
    ),
    MembershipPackage(
      id: 'gold',
      title: 'العضوية الذهبية',
      price: '150',
      priceUnit: 'ريال / سنوياً',
      perks: sharedPerks,
      highlighted: true,
    ),
  ];

  static const List<MembershipBenefit> benefits = [
    MembershipBenefit(
      icon: Icons.confirmation_number_outlined,
      title: 'دخول مجاني',
      body:
          'دخول كافة المباريات المحلية بدون أي رسوم إضافية مع مقاعد مميزة للنخبة.',
    ),
    MembershipBenefit(
      icon: Icons.storefront_outlined,
      title: 'خصومات المتجر',
      body: 'خصومات حصرية على منتجات النادي الرسمية تبدأ من 10% وتصل إلى 25%.',
    ),
    MembershipBenefit(
      icon: Icons.event_available_outlined,
      title: 'فعاليات حصرية',
      body: 'دعوات خاصة للفعاليات والملتقيات الجماهيرية واللقاءات مع اللاعبين.',
    ),
    MembershipBenefit(
      icon: Icons.school_outlined,
      title: 'أولوية الأكاديمية',
      body: 'أولوية التسجيل في أكاديمية الناشئين والبرامج التدريبية الخاصة.',
    ),
    MembershipBenefit(
      icon: Icons.sports_outlined,
      title: 'مرافق مميزة',
      body: 'استخدام المرافق الرياضية والمطاعم والمقاهي بأسعار مخفضة.',
    ),
    MembershipBenefit(
      icon: Icons.weekend_outlined,
      title: 'مقاعد VIP',
      body: 'مقاعد مميزة في المدرجات مع خدمات استقبال خاصة لأعضاء النخبة.',
    ),
  ];

  static const List<MembershipComparisonRow> comparison = [
    MembershipComparisonRow(
      feature: 'دخول المباريات المحلية',
      values: ['✓', '✓', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'خصم المتجر',
      values: ['10%', '15%', '20%', '25%'],
    ),
    MembershipComparisonRow(
      feature: 'النشرة الإخبارية',
      values: ['✓', '✓', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'أولوية حجز الفعاليات',
      values: ['✓', '✓', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'مقاعد مميزة في المدرج',
      values: ['', '✓', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'دعوات حصرية للفعاليات',
      values: ['', '', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'هدية ترحيبية',
      values: ['', '', '✓', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'تغطية أفراد الأسرة',
      values: ['', '', '5 أفراد', '8 أفراد'],
    ),
    MembershipComparisonRow(
      feature: 'أنشطة عائلية خاصة',
      values: ['', '', '', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'أولوية تسجيل الأكاديمية',
      values: ['', '', '', '✓'],
    ),
    MembershipComparisonRow(
      feature: 'السعر السنوي',
      values: ['150 ريال', '450 ريال', '900 ريال', '1200 ريال'],
    ),
  ];

  static const String faqAnswer =
      'يمكنك التسجيل عبر الموقع الإلكتروني أو زيارة مقر النادي وتعبئة نموذج العضوية. يُطلب إرفاق صورة من الهوية الوطنية.';

  static const List<MembershipFaq> faqs = [
    MembershipFaq(
      question: 'كيف يمكنني التسجيل في العضوية؟',
      answer: faqAnswer,
    ),
    MembershipFaq(question: 'هل يمكن ترقية العضوية لاحقاً؟', answer: faqAnswer),
    MembershipFaq(
      question: 'هل العضوية تشمل جميع أفراد الأسرة؟',
      answer: faqAnswer,
    ),
    MembershipFaq(question: 'ما مدة صلاحية العضوية؟', answer: faqAnswer),
    MembershipFaq(question: 'هل يوجد خصم للتجديد المبكر؟', answer: faqAnswer),
  ];
}

class MembershipPackage extends Equatable {
  const MembershipPackage({
    required this.id,
    required this.title,
    required this.price,
    required this.priceUnit,
    required this.perks,
    this.highlighted = false,
  });

  final String id;
  final String title;
  final String price;
  final String priceUnit;
  final List<String> perks;
  final bool highlighted;

  @override
  List<Object?> get props => [id, title, price, priceUnit, perks, highlighted];
}

class MembershipBenefit extends Equatable {
  const MembershipBenefit({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  List<Object?> get props => [icon, title, body];
}

class MembershipComparisonRow extends Equatable {
  const MembershipComparisonRow({required this.feature, required this.values});

  final String feature;
  final List<String> values;

  @override
  List<Object?> get props => [feature, values];
}

class MembershipFaq extends Equatable {
  const MembershipFaq({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  List<Object?> get props => [question, answer];
}
