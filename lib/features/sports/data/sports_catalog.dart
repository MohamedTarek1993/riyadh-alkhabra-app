import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Static sports copy from the website.
/// Replace this catalog with a WordPress plugin/CPT API when it is ready.
abstract final class SportsCatalog {
  static const List<ClubSport> sports = [
    ClubSport(
      id: 'football',
      title: 'كرة القدم',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_soccer,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'volleyball',
      title: 'كرة الطائرة',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_volleyball,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'handball',
      title: 'كرة اليد',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_handball,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'basketball',
      title: 'كرة السلة',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_basketball,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'tennis',
      title: 'التنس',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_tennis,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'athletics',
      title: 'ألعاب القوى',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.directions_run,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'swimming',
      title: 'السباحة',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.pool,
      achievements: _defaultAchievements,
    ),
    ClubSport(
      id: 'table_tennis',
      title: 'تنس الطاولة',
      teamsLabel: '4 فرق',
      teamsCount: 0,
      playersCount: 0,
      coachesCount: 0,
      icon: Icons.sports_tennis,
      achievements: _defaultAchievements,
    ),
  ];

  static const List<String> _defaultAchievements = [
    'بطل المنطقة 2023',
    'بطل المنطقة 2023',
    'بطل المنطقة 2023',
  ];

  static const List<String> sharedSessions = [
    'كرة القدم: 5:00 - 7:00 مساءً',
    'كرة السلة: 6:00 - 8:00 مساءً',
    'السباحة: 4:00 - 6:00 مساءً',
  ];

  static const List<TrainingDay> schedule = [
    TrainingDay(weekday: 'الأحد', sessions: sharedSessions),
    TrainingDay(weekday: 'الإثنين', sessions: sharedSessions),
    TrainingDay(weekday: 'الثلاثاء', sessions: sharedSessions),
    TrainingDay(weekday: 'الأربعاء', sessions: sharedSessions),
    TrainingDay(weekday: 'الخميس', sessions: sharedSessions),
    TrainingDay(weekday: 'الجمعة', sessions: sharedSessions),
    TrainingDay(weekday: 'السبت', sessions: sharedSessions),
  ];
}

class ClubSport extends Equatable {
  const ClubSport({
    required this.id,
    required this.title,
    required this.teamsLabel,
    required this.teamsCount,
    required this.playersCount,
    required this.coachesCount,
    required this.icon,
    required this.achievements,
  });

  final String id;
  final String title;
  final String teamsLabel;
  final int teamsCount;
  final int playersCount;
  final int coachesCount;
  final IconData icon;
  final List<String> achievements;

  @override
  List<Object?> get props => [
    id,
    title,
    teamsLabel,
    teamsCount,
    playersCount,
    coachesCount,
    icon,
    achievements,
  ];
}

class TrainingDay extends Equatable {
  const TrainingDay({required this.weekday, required this.sessions});

  final String weekday;
  final List<String> sessions;

  @override
  List<Object?> get props => [weekday, sessions];
}
