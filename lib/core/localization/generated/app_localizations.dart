import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// اسم التطبيق المعروض للمستخدم
  ///
  /// In ar, this message translates to:
  /// **'رياض الخبراء'**
  String get appName;

  /// No description provided for @appNameFull.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق نادي رياض الخبراء'**
  String get appNameFull;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @news.
  ///
  /// In ar, this message translates to:
  /// **'الأخبار'**
  String get news;

  /// No description provided for @matches.
  ///
  /// In ar, this message translates to:
  /// **'الفعاليات'**
  String get matches;

  /// No description provided for @squad.
  ///
  /// In ar, this message translates to:
  /// **'الفريق'**
  String get squad;

  /// No description provided for @club.
  ///
  /// In ar, this message translates to:
  /// **'النادي'**
  String get club;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get comingSoon;

  /// No description provided for @phaseScaffoldHint.
  ///
  /// In ar, this message translates to:
  /// **'تم تأسيس الشاشة ضمن المعمارية. المحتوى سيُضاف في المرحلة المخصصة.'**
  String get phaseScaffoldHint;

  /// No description provided for @homeComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'شاشة الرئيسية جاهزة للمرحلة 3'**
  String get homeComingSoon;

  /// No description provided for @newsComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'مركز الأخبار جاهز للمرحلة 4'**
  String get newsComingSoon;

  /// No description provided for @matchesComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'الفعاليات جاهزة للمراحل التالية'**
  String get matchesComingSoon;

  /// No description provided for @squadComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قائمة اللاعبين جاهزة للمرحلة 5'**
  String get squadComingSoon;

  /// No description provided for @clubComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'عن النادي جاهز للمرحلة 6'**
  String get clubComingSoon;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @seeAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get seeAll;

  /// No description provided for @clubNews.
  ///
  /// In ar, this message translates to:
  /// **'أخبار النادي'**
  String get clubNews;

  /// No description provided for @sportsTeams.
  ///
  /// In ar, this message translates to:
  /// **'الألعاب والفرق الرياضية'**
  String get sportsTeams;

  /// No description provided for @sportsTeamsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يضم النادي نخبة من الألعاب الرياضية بفرقها المختلفة'**
  String get sportsTeamsSubtitle;

  /// No description provided for @upcomingEvents.
  ///
  /// In ar, this message translates to:
  /// **'الفعاليات القادمة'**
  String get upcomingEvents;

  /// No description provided for @memberships.
  ///
  /// In ar, this message translates to:
  /// **'العضويات'**
  String get memberships;

  /// No description provided for @clubProducts.
  ///
  /// In ar, this message translates to:
  /// **'منتجات النادي'**
  String get clubProducts;

  /// No description provided for @contactUs.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get contactUs;

  /// No description provided for @clubLegacyTitle.
  ///
  /// In ar, this message translates to:
  /// **'إرث رياضي يمتد لعقود من الإنجاز'**
  String get clubLegacyTitle;

  /// No description provided for @clubLegacyBody.
  ///
  /// In ar, this message translates to:
  /// **'منذ تأسيسه، ظل نادي رياض الخبراء منارة رياضية واجتماعية في المنطقة، يحتضن المواهب ويصقل الأبطال ويسهم في بناء مجتمع صحي ومتماسك.'**
  String get clubLegacyBody;

  /// No description provided for @officialSiteBadge.
  ///
  /// In ar, this message translates to:
  /// **'الموقع الرسمي لنادي رياض الخبراء'**
  String get officialSiteBadge;

  /// No description provided for @heroBelongingTitle.
  ///
  /// In ar, this message translates to:
  /// **'انتماءٌ لا يعرف الحدود'**
  String get heroBelongingTitle;

  /// No description provided for @heroBelongingBody.
  ///
  /// In ar, this message translates to:
  /// **'نادي رياض الخبراء الرياضي ... أكثر من ستة عقود من العطاء والتميّز، نصنع معاً أجيالاً من الأبطال ونعزز الرياضة في مجتمعنا.'**
  String get heroBelongingBody;

  /// No description provided for @joinTheFamily.
  ///
  /// In ar, this message translates to:
  /// **'انضم إلى العائلة'**
  String get joinTheFamily;

  /// No description provided for @learnAboutUs.
  ///
  /// In ar, this message translates to:
  /// **'تعرّف علينا'**
  String get learnAboutUs;

  /// No description provided for @address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get address;

  /// No description provided for @phone.
  ///
  /// In ar, this message translates to:
  /// **'الهاتف'**
  String get phone;

  /// No description provided for @email.
  ///
  /// In ar, this message translates to:
  /// **'البريد'**
  String get email;

  /// No description provided for @workingHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات العمل'**
  String get workingHours;

  /// No description provided for @emptyNews.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أخبار حالياً'**
  String get emptyNews;

  /// No description provided for @emptyEvents.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد فعاليات حالياً'**
  String get emptyEvents;

  /// No description provided for @emptyProducts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات حالياً'**
  String get emptyProducts;

  /// No description provided for @searchNews.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الأخبار'**
  String get searchNews;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allCategories;

  /// No description provided for @share.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get share;

  /// No description provided for @searchMembers.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن عضو'**
  String get searchMembers;

  /// No description provided for @allMemberships.
  ///
  /// In ar, this message translates to:
  /// **'كل العضويات'**
  String get allMemberships;

  /// No description provided for @emptyMembers.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد أعضاء حالياً'**
  String get emptyMembers;

  /// No description provided for @noMemberBio.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نبذة متاحة لهذا العضو'**
  String get noMemberBio;

  /// No description provided for @openMenu.
  ///
  /// In ar, this message translates to:
  /// **'فتح القائمة'**
  String get openMenu;

  /// No description provided for @menuCloseHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر قسماً للتنقل في التطبيق'**
  String get menuCloseHint;

  /// No description provided for @eventsAgenda.
  ///
  /// In ar, this message translates to:
  /// **'الأجندة'**
  String get eventsAgenda;

  /// No description provided for @upcomingEventsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'احجز مكانك في فعالياتنا المميزة وكن جزءاً من اللحظات التي تصنع التاريخ.'**
  String get upcomingEventsSubtitle;

  /// No description provided for @pastEvents.
  ///
  /// In ar, this message translates to:
  /// **'فعاليات سابقة'**
  String get pastEvents;

  /// No description provided for @pastEventsBadge.
  ///
  /// In ar, this message translates to:
  /// **'ذكريات'**
  String get pastEventsBadge;

  /// No description provided for @pastEventsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نظرة على بعض الفعاليات التي نظمها النادي وأثرت في مجتمعنا.'**
  String get pastEventsSubtitle;

  /// No description provided for @emptyPastEvents.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد فعاليات سابقة'**
  String get emptyPastEvents;

  /// No description provided for @eventEnded.
  ///
  /// In ar, this message translates to:
  /// **'انتهت'**
  String get eventEnded;

  /// No description provided for @eventDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get eventDate;

  /// No description provided for @eventTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get eventTime;

  /// No description provided for @eventVenue.
  ///
  /// In ar, this message translates to:
  /// **'المكان'**
  String get eventVenue;

  /// No description provided for @attendanceGuide.
  ///
  /// In ar, this message translates to:
  /// **'دليل الحضور'**
  String get attendanceGuide;

  /// No description provided for @attendanceTipsTitle.
  ///
  /// In ar, this message translates to:
  /// **'نصائح للحضور'**
  String get attendanceTipsTitle;

  /// No description provided for @attendanceTipsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'احرص على اتباع هذه الإرشادات لضمان تجربة مريحة وآمنة.'**
  String get attendanceTipsSubtitle;

  /// No description provided for @tipBookTitle.
  ///
  /// In ar, this message translates to:
  /// **'احجز مسبقاً'**
  String get tipBookTitle;

  /// No description provided for @tipBookBody.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من حجز تذكرتك عبر الموقع لتجنب الازدحام.'**
  String get tipBookBody;

  /// No description provided for @tipArriveTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصول مبكر'**
  String get tipArriveTitle;

  /// No description provided for @tipArriveBody.
  ///
  /// In ar, this message translates to:
  /// **'حاول الوصول قبل ساعة من بدء الفعالية.'**
  String get tipArriveBody;

  /// No description provided for @tipParkingTitle.
  ///
  /// In ar, this message translates to:
  /// **'موقف السيارات'**
  String get tipParkingTitle;

  /// No description provided for @tipParkingBody.
  ///
  /// In ar, this message translates to:
  /// **'مواقف متاحة مجاناً لحضور الفعاليات.'**
  String get tipParkingBody;

  /// No description provided for @tipSafetyTitle.
  ///
  /// In ar, this message translates to:
  /// **'السلامة'**
  String get tipSafetyTitle;

  /// No description provided for @tipSafetyBody.
  ///
  /// In ar, this message translates to:
  /// **'اتبع إرشادات الفريق الطبي والأمني داخل المنشآت.'**
  String get tipSafetyBody;

  /// No description provided for @eventsAlertsTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا تفوّت أي فعالية'**
  String get eventsAlertsTitle;

  /// No description provided for @eventsAlertsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اشترك لتصلك تنبيهات الفعاليات القادمة والعروض الحصرية مباشرة.'**
  String get eventsAlertsSubtitle;

  /// No description provided for @enableEventAlerts.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل التنبيهات'**
  String get enableEventAlerts;

  /// No description provided for @joinUs.
  ///
  /// In ar, this message translates to:
  /// **'انضم إلينا'**
  String get joinUs;

  /// No description provided for @membershipPackages.
  ///
  /// In ar, this message translates to:
  /// **'باقات العضوية'**
  String get membershipPackages;

  /// No description provided for @membershipPackagesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر العضوية المناسبة لك وكن جزءاً من عائلة رياض الخبراء، مع مزايا حصرية وتجربة جماهيرية استثنائية.'**
  String get membershipPackagesSubtitle;

  /// No description provided for @subscribeNow.
  ///
  /// In ar, this message translates to:
  /// **'اشترك الآن'**
  String get subscribeNow;

  /// No description provided for @membersBadge.
  ///
  /// In ar, this message translates to:
  /// **'الأعضاء'**
  String get membersBadge;

  /// No description provided for @ourMembers.
  ///
  /// In ar, this message translates to:
  /// **'أعضائنا'**
  String get ourMembers;

  /// No description provided for @exclusiveBenefitsBadge.
  ///
  /// In ar, this message translates to:
  /// **'مزايا حصرية'**
  String get exclusiveBenefitsBadge;

  /// No description provided for @exclusiveBenefitsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ماذا تحصل مع عضويتك؟'**
  String get exclusiveBenefitsTitle;

  /// No description provided for @exclusiveBenefitsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'مجموعة من المزايا والخدمات تُقدم لأعضاء النادي لضمان تجربة استثنائية.'**
  String get exclusiveBenefitsSubtitle;

  /// No description provided for @comparePackagesBadge.
  ///
  /// In ar, this message translates to:
  /// **'قارن بين الباقات'**
  String get comparePackagesBadge;

  /// No description provided for @comparePackagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'جدول مقارنة العضويات'**
  String get comparePackagesTitle;

  /// No description provided for @comparePackagesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'قارن بين باقات العضوية المختلفة لاختيار ما يناسبك.'**
  String get comparePackagesSubtitle;

  /// No description provided for @comparisonFeature.
  ///
  /// In ar, this message translates to:
  /// **'الميزة'**
  String get comparisonFeature;

  /// No description provided for @membershipFaqBadge.
  ///
  /// In ar, this message translates to:
  /// **'أسئلة شائعة'**
  String get membershipFaqBadge;

  /// No description provided for @membershipFaqTitle.
  ///
  /// In ar, this message translates to:
  /// **'كل ما تريد معرفته عن العضوية'**
  String get membershipFaqTitle;

  /// No description provided for @membershipFaqSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إجابات على أكثر الأسئلة التي تهم أعضاءنا ومرتادينا.'**
  String get membershipFaqSubtitle;

  /// No description provided for @startJourneyTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك معنا اليوم'**
  String get startJourneyTitle;

  /// No description provided for @startJourneySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'انضم لعائلة رياض الخبراء واستمتع بمزايا حصرية، تجربة جماهيرية استثنائية، ومجتمع رياضي حي.'**
  String get startJourneySubtitle;

  /// No description provided for @registerNow.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الآن'**
  String get registerNow;

  /// No description provided for @ourSports.
  ///
  /// In ar, this message translates to:
  /// **'رياضاتنا'**
  String get ourSports;

  /// No description provided for @sportsPageSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يضم النادي نخبة من الألعاب الرياضية بفرقها المختلفة، من كرة القدم إلى الألعاب الفردية والجماعية.'**
  String get sportsPageSubtitle;

  /// No description provided for @teamDetailsBadge.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الفرق'**
  String get teamDetailsBadge;

  /// No description provided for @exploreSportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'استكشف كل لعبة'**
  String get exploreSportsTitle;

  /// No description provided for @exploreSportsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تعرف على تفاصيل فرقنا، إنجازاتها، وما تقدمه من برامج تدريبية.'**
  String get exploreSportsSubtitle;

  /// No description provided for @sportTeamsCount.
  ///
  /// In ar, this message translates to:
  /// **'فرق'**
  String get sportTeamsCount;

  /// No description provided for @sportPlayersCount.
  ///
  /// In ar, this message translates to:
  /// **'لاعب'**
  String get sportPlayersCount;

  /// No description provided for @sportCoachesCount.
  ///
  /// In ar, this message translates to:
  /// **'مدرب'**
  String get sportCoachesCount;

  /// No description provided for @topAchievements.
  ///
  /// In ar, this message translates to:
  /// **'أبرز الإنجازات'**
  String get topAchievements;

  /// No description provided for @trainingProgramBadge.
  ///
  /// In ar, this message translates to:
  /// **'البرنامج التدريبي'**
  String get trainingProgramBadge;

  /// No description provided for @weeklyTrainingTitle.
  ///
  /// In ar, this message translates to:
  /// **'جدول التدريبات الأسبوعي'**
  String get weeklyTrainingTitle;

  /// No description provided for @weeklyTrainingSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تعرف على مواعيد التدريبات لجميع الفرق والألعاب طوال الأسبوع.'**
  String get weeklyTrainingSubtitle;

  /// No description provided for @joinATeamTitle.
  ///
  /// In ar, this message translates to:
  /// **'انضم لأحد فرقنا'**
  String get joinATeamTitle;

  /// No description provided for @joinATeamSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'هل تملك شغفاً رياضياً وتبحث عن بيئة محفزة؟ نفتح باب التسجيل للفرق والأكاديمية على مدار العام.'**
  String get joinATeamSubtitle;

  /// No description provided for @registerInterest.
  ///
  /// In ar, this message translates to:
  /// **'سجّل اهتمامك'**
  String get registerInterest;

  /// No description provided for @whoWeAre.
  ///
  /// In ar, this message translates to:
  /// **'من نحن'**
  String get whoWeAre;

  /// No description provided for @aboutClubTitle.
  ///
  /// In ar, this message translates to:
  /// **'عن نادي رياض الخبراء'**
  String get aboutClubTitle;

  /// No description provided for @aboutClubSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إرث رياضي يمتد لأكثر من ستة عقود من العطاء والتميّز، نصنع فيه الأبطال ونبني مجتمعاً رياضياً متماسكاً.'**
  String get aboutClubSubtitle;

  /// No description provided for @ourStoryBadge.
  ///
  /// In ar, this message translates to:
  /// **'مسيرة عطاء'**
  String get ourStoryBadge;

  /// No description provided for @ourStoryTitle.
  ///
  /// In ar, this message translates to:
  /// **'مسيرة عطاء بدأت بحلم'**
  String get ourStoryTitle;

  /// No description provided for @ourStorySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'منذ عام 1962 ونادي رياض الخبراء منارة رياضية واجتماعية في المنطقة.'**
  String get ourStorySubtitle;

  /// No description provided for @ourStoryBodyOne.
  ///
  /// In ar, this message translates to:
  /// **'منذ عام 1962، ظل نادي رياض الخبراء منارة رياضية واجتماعية في المنطقة، بدأ بجهود نخبة من أبناء الحي المتحمسين للرياضة، وتطوّر ليصبح مؤسسة متكاملة تحتضن المواهب وتصنع الأبطال.'**
  String get ourStoryBodyOne;

  /// No description provided for @ourStoryBodyTwo.
  ///
  /// In ar, this message translates to:
  /// **'نؤمن في نادي رياض الخبراء أن الرياضة ليست مجرد ملاعب وبطولات، بل وسيلة لبناء الإنسان والمجتمع. لذلك نستثمر في الأجيال الصاعدة، ونوفر بيئة تدريبية متكاملة، ونرسّخ قيم الانضباط والروح الرياضية والعمل الجماعي.'**
  String get ourStoryBodyTwo;

  /// No description provided for @ourVision.
  ///
  /// In ar, this message translates to:
  /// **'رؤيتنا'**
  String get ourVision;

  /// No description provided for @ourVisionBody.
  ///
  /// In ar, this message translates to:
  /// **'أن نكون النادي الأكثر تأثيراً في المنطقة ومنارةً للمواهب.'**
  String get ourVisionBody;

  /// No description provided for @ourMission.
  ///
  /// In ar, this message translates to:
  /// **'رسالتنا'**
  String get ourMission;

  /// No description provided for @ourMissionBody.
  ///
  /// In ar, this message translates to:
  /// **'احتضان المواهب وصقل الأبطال وتعزيز الرياضة والصحة في المجتمع.'**
  String get ourMissionBody;

  /// No description provided for @ourValuesBadge.
  ///
  /// In ar, this message translates to:
  /// **'قيمنا'**
  String get ourValuesBadge;

  /// No description provided for @ourValuesTitle.
  ///
  /// In ar, this message translates to:
  /// **'القيم التي نؤمن بها'**
  String get ourValuesTitle;

  /// No description provided for @ourValuesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أربع قيم راسخة تشكّل هويتنا وتوجّه كل قرار نتخذه داخل الملعب وخارجه.'**
  String get ourValuesSubtitle;

  /// No description provided for @valueBelongingTitle.
  ///
  /// In ar, this message translates to:
  /// **'الانتماء'**
  String get valueBelongingTitle;

  /// No description provided for @valueBelongingBody.
  ///
  /// In ar, this message translates to:
  /// **'نغرس روح الفريق والولاء في كل لاعب وعضو وجمهور.'**
  String get valueBelongingBody;

  /// No description provided for @valueExcellenceTitle.
  ///
  /// In ar, this message translates to:
  /// **'التميّز'**
  String get valueExcellenceTitle;

  /// No description provided for @valueExcellenceBody.
  ///
  /// In ar, this message translates to:
  /// **'نسعى دائماً لتحقيق أعلى مستويات الأداء والمنافسة الشريفة.'**
  String get valueExcellenceBody;

  /// No description provided for @valueHealthTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصحة'**
  String get valueHealthTitle;

  /// No description provided for @valueHealthBody.
  ///
  /// In ar, this message translates to:
  /// **'نرتقي بمستوى اللياقة والصحة العامة في مجتمعنا ومحيطنا.'**
  String get valueHealthBody;

  /// No description provided for @valueCommunityTitle.
  ///
  /// In ar, this message translates to:
  /// **'المجتمع'**
  String get valueCommunityTitle;

  /// No description provided for @valueCommunityBody.
  ///
  /// In ar, this message translates to:
  /// **'نشكّل بيئة داعمة تحتضن الجميع بلا استثناء وبلا حدود.'**
  String get valueCommunityBody;

  /// No description provided for @milestonesBadge.
  ///
  /// In ar, this message translates to:
  /// **'محطات'**
  String get milestonesBadge;

  /// No description provided for @milestonesTitle.
  ///
  /// In ar, this message translates to:
  /// **'محطات في مسيرة النادي'**
  String get milestonesTitle;

  /// No description provided for @milestonesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'لمحة عن أبرز المحطات التي شكّلت هويتنا وقادتنا إلى ما نحن عليه اليوم.'**
  String get milestonesSubtitle;

  /// No description provided for @milestoneFoundingTitle.
  ///
  /// In ar, this message translates to:
  /// **'1962 — التأسيس'**
  String get milestoneFoundingTitle;

  /// No description provided for @milestoneFoundingBody.
  ///
  /// In ar, this message translates to:
  /// **'تأسيس النادي بجهود أبناء المنطقة ليكون منارة رياضية واجتماعية تحتضن الشباب.'**
  String get milestoneFoundingBody;

  /// No description provided for @facilitiesBadge.
  ///
  /// In ar, this message translates to:
  /// **'المنشآت'**
  String get facilitiesBadge;

  /// No description provided for @facilitiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'منشآت بمعايير عالمية'**
  String get facilitiesTitle;

  /// No description provided for @facilitiesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'بنية تحتية رياضية متكاملة توفّر بيئة مثالية للتدريب والمنافسة والترفيه.'**
  String get facilitiesSubtitle;

  /// No description provided for @facilityStadiumTitle.
  ///
  /// In ar, this message translates to:
  /// **'الاستاد الرئيسي'**
  String get facilityStadiumTitle;

  /// No description provided for @facilityStadiumBody.
  ///
  /// In ar, this message translates to:
  /// **'ملعب رئيسي بمواصفات حديثة يتسع لآلاف المشجعين ويستضيف المباريات الرسمية.'**
  String get facilityStadiumBody;

  /// No description provided for @hereToHelp.
  ///
  /// In ar, this message translates to:
  /// **'نحن هنا لخدمتك'**
  String get hereToHelp;

  /// No description provided for @contactUsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'لديك سؤال أو اقتراح أو استفسار؟ يسعدنا التواصل معك، وسيقوم فريقنا بالرد عليك في أقرب وقت.'**
  String get contactUsSubtitle;

  /// No description provided for @joinTheJourneyTitle.
  ///
  /// In ar, this message translates to:
  /// **'كن جزءاً من مسيرة رياض الخبراء'**
  String get joinTheJourneyTitle;

  /// No description provided for @joinTheJourneySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سواء كنت لاعباً أو مشجعاً أو شريكاً، نرحّب بك في عائلة نادي رياض الخبراء. انضم إلينا اليوم وكن شريكاً في صناعة الأبطال.'**
  String get joinTheJourneySubtitle;

  /// No description provided for @sendMessage.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رسالة'**
  String get sendMessage;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسمك الكامل'**
  String get fullNameHint;

  /// No description provided for @emailHint.
  ///
  /// In ar, this message translates to:
  /// **'example@email.com'**
  String get emailHint;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneNumber;

  /// No description provided for @mobileNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الجوال'**
  String get mobileNumber;

  /// No description provided for @phoneHint.
  ///
  /// In ar, this message translates to:
  /// **'05xxxxxxxx'**
  String get phoneHint;

  /// No description provided for @requiredField.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني غير صالح'**
  String get invalidEmail;

  /// No description provided for @invalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم جوال من 10 أرقام يبدأ بـ 05'**
  String get invalidPhone;

  /// No description provided for @invalidNationalId.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم هوية من 10 أرقام'**
  String get invalidNationalId;

  /// No description provided for @formSentBody.
  ///
  /// In ar, this message translates to:
  /// **'تم استلام طلبك، وسنتواصل معك قريباً.'**
  String get formSentBody;

  /// No description provided for @chooseSubject.
  ///
  /// In ar, this message translates to:
  /// **'اختر الموضوع'**
  String get chooseSubject;

  /// No description provided for @yourMessage.
  ///
  /// In ar, this message translates to:
  /// **'رسالتك'**
  String get yourMessage;

  /// No description provided for @messageHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالتك هنا'**
  String get messageHint;

  /// No description provided for @sendMessageAction.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرسالة'**
  String get sendMessageAction;

  /// No description provided for @contactFormTitle.
  ///
  /// In ar, this message translates to:
  /// **'راسل النادي'**
  String get contactFormTitle;

  /// No description provided for @contactFormSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'املأ النموذج وسيصلك الرد من الفريق المختص.'**
  String get contactFormSubtitle;

  /// No description provided for @departmentsBadge.
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get departmentsBadge;

  /// No description provided for @departmentsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مباشر مع القسم المناسب'**
  String get departmentsTitle;

  /// No description provided for @departmentsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر القسم الذي يتعلق باستفسارك للحصول على رد أسرع وأكثر دقة.'**
  String get departmentsSubtitle;

  /// No description provided for @deptGeneral.
  ///
  /// In ar, this message translates to:
  /// **'الخدمة العامة'**
  String get deptGeneral;

  /// No description provided for @deptGeneralBody.
  ///
  /// In ar, this message translates to:
  /// **'للاستفسارات العامة وخدمات الأعضاء اليومية.'**
  String get deptGeneralBody;

  /// No description provided for @deptSports.
  ///
  /// In ar, this message translates to:
  /// **'الشؤون الرياضية'**
  String get deptSports;

  /// No description provided for @deptSportsBody.
  ///
  /// In ar, this message translates to:
  /// **'للفرق والبطولات والبرامج الرياضية.'**
  String get deptSportsBody;

  /// No description provided for @deptAcademy.
  ///
  /// In ar, this message translates to:
  /// **'الأكاديمية والمواهب'**
  String get deptAcademy;

  /// No description provided for @deptAcademyBody.
  ///
  /// In ar, this message translates to:
  /// **'للتسجيل في الأكاديمية وبرامج الناشئين.'**
  String get deptAcademyBody;

  /// No description provided for @deptStore.
  ///
  /// In ar, this message translates to:
  /// **'المتجر والمنتجات'**
  String get deptStore;

  /// No description provided for @deptStoreBody.
  ///
  /// In ar, this message translates to:
  /// **'لطلبات المتجر والمنتجات الرسمية.'**
  String get deptStoreBody;

  /// No description provided for @deptEvents.
  ///
  /// In ar, this message translates to:
  /// **'الفعاليات والحجز'**
  String get deptEvents;

  /// No description provided for @deptEventsBody.
  ///
  /// In ar, this message translates to:
  /// **'لحجز الفعاليات والاستفسار عن المواعيد.'**
  String get deptEventsBody;

  /// No description provided for @deptHr.
  ///
  /// In ar, this message translates to:
  /// **'الموارد البشرية'**
  String get deptHr;

  /// No description provided for @deptHrBody.
  ///
  /// In ar, this message translates to:
  /// **'لطلبات التوظيف والانضمام لفريق العمل.'**
  String get deptHrBody;

  /// No description provided for @nationalId.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهوية'**
  String get nationalId;

  /// No description provided for @nationalIdHint.
  ///
  /// In ar, this message translates to:
  /// **'1xxxxxxxxx'**
  String get nationalIdHint;

  /// No description provided for @membershipType.
  ///
  /// In ar, this message translates to:
  /// **'نوع العضوية'**
  String get membershipType;

  /// No description provided for @membershipFormTitle.
  ///
  /// In ar, this message translates to:
  /// **'نموذج تسجيل العضوية'**
  String get membershipFormTitle;

  /// No description provided for @membershipFormSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'املأ بياناتك وسيتواصل معك فريق العضويات خلال 24 ساعة لإتمام التسجيل والدفع.'**
  String get membershipFormSubtitle;

  /// No description provided for @birthDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الميلاد'**
  String get birthDate;

  /// No description provided for @birthDateHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ'**
  String get birthDateHint;

  /// No description provided for @extraNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات إضافية (اختياري)'**
  String get extraNotes;

  /// No description provided for @extraNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'أي تفاصيل تود إضافتها'**
  String get extraNotesHint;

  /// No description provided for @submitMembership.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب التسجيل'**
  String get submitMembership;

  /// No description provided for @membershipPrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'بياناتك محمية وتُستخدم فقط لأغراض التسجيل والتواصل معك.'**
  String get membershipPrivacyNote;

  /// No description provided for @newsletterTitle.
  ///
  /// In ar, this message translates to:
  /// **'اشترك في التنبيهات'**
  String get newsletterTitle;

  /// No description provided for @newsletterSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اشترك لتصلك تنبيهات الفعاليات القادمة والعروض الحصرية مباشرة.'**
  String get newsletterSubtitle;

  /// No description provided for @newsletterHint.
  ///
  /// In ar, this message translates to:
  /// **'بريدك الإلكتروني'**
  String get newsletterHint;

  /// No description provided for @surveys.
  ///
  /// In ar, this message translates to:
  /// **'الاستطلاعات'**
  String get surveys;

  /// No description provided for @surveyPageTitle.
  ///
  /// In ar, this message translates to:
  /// **'صوتك يصنع الفارق'**
  String get surveyPageTitle;

  /// No description provided for @surveyPageSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'شارك في استطلاعاتنا وساعدنا على تحسين تجربتك وبناء نادٍ يليق بطموحات جماهيره.'**
  String get surveyPageSubtitle;

  /// No description provided for @surveyFaqTitle.
  ///
  /// In ar, this message translates to:
  /// **'كل ما تريد معرفته عن الاستطلاعات'**
  String get surveyFaqTitle;

  /// No description provided for @surveyFaqSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'إجابات على الأسئلة الأكثر تكراراً حول مشاركتك.'**
  String get surveyFaqSubtitle;

  /// No description provided for @surveyFaqQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل إجاباتي في الاستطلاع سرية؟'**
  String get surveyFaqQuestion;

  /// No description provided for @surveyFaqAnswer.
  ///
  /// In ar, this message translates to:
  /// **'نعم، جميع الإجابات تُستخدم لأغراض التحسين والتطوير، ولا تُشارك مع أي جهة خارجية.'**
  String get surveyFaqAnswer;

  /// No description provided for @surveyFormTitle.
  ///
  /// In ar, this message translates to:
  /// **'استطلاع رضا الجماهير'**
  String get surveyFormTitle;

  /// No description provided for @surveyFormSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أجب على الأسئلة التالية وساعدنا في تطوير تجربتك مع النادي.'**
  String get surveyFormSubtitle;

  /// No description provided for @surveyNameOptional.
  ///
  /// In ar, this message translates to:
  /// **'الاسم (اختياري)'**
  String get surveyNameOptional;

  /// No description provided for @surveyNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك'**
  String get surveyNameHint;

  /// No description provided for @surveySatisfaction.
  ///
  /// In ar, this message translates to:
  /// **'ما مدى رضاك عن تجربتك مع النادي هذا الموسم؟'**
  String get surveySatisfaction;

  /// No description provided for @surveyLike.
  ///
  /// In ar, this message translates to:
  /// **'ما أكثر ما يعجبك في النادي؟'**
  String get surveyLike;

  /// No description provided for @surveyImprove.
  ///
  /// In ar, this message translates to:
  /// **'ما الذي تود أن نحسّنه؟'**
  String get surveyImprove;

  /// No description provided for @surveyImproveHint.
  ///
  /// In ar, this message translates to:
  /// **'شاركنا ملاحظاتك واقتراحاتك'**
  String get surveyImproveHint;

  /// No description provided for @submitSurvey.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الإجابات'**
  String get submitSurvey;

  /// No description provided for @surveyPrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'إجاباتك تُستخدم فقط لأغراض التحسين والتطوير.'**
  String get surveyPrivacyNote;

  /// No description provided for @careers.
  ///
  /// In ar, this message translates to:
  /// **'التوظيف'**
  String get careers;

  /// No description provided for @careersTitle.
  ///
  /// In ar, this message translates to:
  /// **'انضم إلى فريق العمل'**
  String get careersTitle;

  /// No description provided for @careersSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كن جزءاً من فريق نادي رياض الخبراء، وشاركنا صناعة النجاح في بيئة عمل محفزة.'**
  String get careersSubtitle;

  /// No description provided for @leadershipBadge.
  ///
  /// In ar, this message translates to:
  /// **'مجلس الإدارة والقيادة'**
  String get leadershipBadge;

  /// No description provided for @leadershipName.
  ///
  /// In ar, this message translates to:
  /// **'م. سعد الجوي'**
  String get leadershipName;

  /// No description provided for @leadershipRole.
  ///
  /// In ar, this message translates to:
  /// **'رئيس مجلس الإدارة'**
  String get leadershipRole;

  /// No description provided for @currentOpenings.
  ///
  /// In ar, this message translates to:
  /// **'فرص العمل الحالية'**
  String get currentOpenings;

  /// No description provided for @currentOpeningsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نبحث عن كفاءات شغوفة بالرياضة والتميّز للانضمام إلى عائلتنا.'**
  String get currentOpeningsSubtitle;

  /// No description provided for @emptyJobs.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وظائف معلنة حالياً. يمكنك إرسال بياناتك وسنتواصل عند توفر الفرصة.'**
  String get emptyJobs;

  /// No description provided for @jobFormTitle.
  ///
  /// In ar, this message translates to:
  /// **'نموذج التقديم'**
  String get jobFormTitle;

  /// No description provided for @jobFormSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أرسل بياناتك وسيتواصل معك فريق الموارد البشرية عند توفر الفرصة المناسبة.'**
  String get jobFormSubtitle;

  /// No description provided for @desiredJob.
  ///
  /// In ar, this message translates to:
  /// **'الوظيفة المطلوبة'**
  String get desiredJob;

  /// No description provided for @yearsExperience.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get yearsExperience;

  /// No description provided for @aboutYou.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عنك'**
  String get aboutYou;

  /// No description provided for @aboutYouHint.
  ///
  /// In ar, this message translates to:
  /// **'عرّفنا بنفسك وبخبراتك ولماذا ترغب بالانضمام إلينا'**
  String get aboutYouHint;

  /// No description provided for @submitApplication.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get submitApplication;

  /// No description provided for @fullTime.
  ///
  /// In ar, this message translates to:
  /// **'دوام كامل'**
  String get fullTime;

  /// No description provided for @clubHeadquarters.
  ///
  /// In ar, this message translates to:
  /// **'مقر النادي'**
  String get clubHeadquarters;

  /// No description provided for @clubStrategy.
  ///
  /// In ar, this message translates to:
  /// **'استراتيجية النادي'**
  String get clubStrategy;

  /// No description provided for @viewStrategy.
  ///
  /// In ar, this message translates to:
  /// **'استعرض الاستراتيجية كاملة'**
  String get viewStrategy;

  /// No description provided for @strategyTitle.
  ///
  /// In ar, this message translates to:
  /// **'خطة نحو 2030'**
  String get strategyTitle;

  /// No description provided for @strategySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'خطة طموحة تقود مسيرتنا نحو التميّز الرياضي وتنمية المواهب والاستدامة وخدمة المجتمع.'**
  String get strategySubtitle;

  /// No description provided for @strategyVisionBody.
  ///
  /// In ar, this message translates to:
  /// **'أن نكون النادي الرياضي الأكثر تأثيراً في المنطقة، منارة للمواهب ونموذجاً يحتذى به في الرياضة المجتمعية والتميّز المؤسسي.'**
  String get strategyVisionBody;

  /// No description provided for @strategyMissionBody.
  ///
  /// In ar, this message translates to:
  /// **'احتضان المواهب وصقل الأبطال، وتعزيز الرياضة والصحة في المجتمع، عبر برامج نوعية وشراكات مستدامة.'**
  String get strategyMissionBody;

  /// No description provided for @pillarsBadge.
  ///
  /// In ar, this message translates to:
  /// **'الركائز'**
  String get pillarsBadge;

  /// No description provided for @pillarsTitle.
  ///
  /// In ar, this message translates to:
  /// **'ركائز الاستراتيجية'**
  String get pillarsTitle;

  /// No description provided for @pillarsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أربع ركائز أساسية تقود مسيرتنا وتوجه قراراتنا نحو تحقيق أهدافنا.'**
  String get pillarsSubtitle;

  /// No description provided for @pillarExcellenceTitle.
  ///
  /// In ar, this message translates to:
  /// **'التميّز الرياضي'**
  String get pillarExcellenceTitle;

  /// No description provided for @pillarExcellenceBody.
  ///
  /// In ar, this message translates to:
  /// **'بناء فرق تنافسية قادرة على حصد البطولات وتمثيل المنطقة بكل فخر.'**
  String get pillarExcellenceBody;

  /// No description provided for @pillarTalentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تنمية المواهب'**
  String get pillarTalentTitle;

  /// No description provided for @pillarTalentBody.
  ///
  /// In ar, this message translates to:
  /// **'أكاديميات متخصصة لصقل الناشئين واكتشاف الأبطال منذ الصغر.'**
  String get pillarTalentBody;

  /// No description provided for @pillarSustainabilityTitle.
  ///
  /// In ar, this message translates to:
  /// **'الاستدامة'**
  String get pillarSustainabilityTitle;

  /// No description provided for @pillarSustainabilityBody.
  ///
  /// In ar, this message translates to:
  /// **'استدامة مالية وإدارية عبر الشراكات والرعاية لضمان استمرار العطاء.'**
  String get pillarSustainabilityBody;

  /// No description provided for @pillarCommunityTitle.
  ///
  /// In ar, this message translates to:
  /// **'المسؤولية المجتمعية'**
  String get pillarCommunityTitle;

  /// No description provided for @pillarCommunityBody.
  ///
  /// In ar, this message translates to:
  /// **'الرياضة للجميع… برامج مجتمعية تعزز الصحة والانتماء.'**
  String get pillarCommunityBody;

  /// No description provided for @goalsBadge.
  ///
  /// In ar, this message translates to:
  /// **'الأهداف'**
  String get goalsBadge;

  /// No description provided for @goalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهداف استراتيجية قابلة للقياس'**
  String get goalsTitle;

  /// No description provided for @goalsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أهداف واضحة نسعى لتحقيقها ضمن رؤية 2030.'**
  String get goalsSubtitle;

  /// No description provided for @goalPractice.
  ///
  /// In ar, this message translates to:
  /// **'رفع عدد ممارسي الرياضة في المنطقة بنسبة 30% بحلول 2030'**
  String get goalPractice;

  /// No description provided for @goalAcademy.
  ///
  /// In ar, this message translates to:
  /// **'تطوير أكاديمية ناشئين بمعايير عالمية ضمن أفضل 5 أكاديميات محلياً'**
  String get goalAcademy;

  /// No description provided for @goalFinance.
  ///
  /// In ar, this message translates to:
  /// **'تحقيق استدامة مالية عبر الشراكات والرعايات الاستراتيجية'**
  String get goalFinance;

  /// No description provided for @goalTitles.
  ///
  /// In ar, this message translates to:
  /// **'المنافسة على البطولات الوطنية في خمس ألعاب رياضية على الأقل'**
  String get goalTitles;

  /// No description provided for @goalDigital.
  ///
  /// In ar, this message translates to:
  /// **'بناء منظومة رقمية متكاملة لخدمة الأعضاء والجماهير'**
  String get goalDigital;

  /// No description provided for @splashTagline.
  ///
  /// In ar, this message translates to:
  /// **'نادي رياضي… انطلاقة بصافرة'**
  String get splashTagline;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
