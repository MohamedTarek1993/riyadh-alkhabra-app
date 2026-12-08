import 'package:aljawaa/app.dart';
import 'package:aljawaa/core/di/injection.dart';
import 'package:aljawaa/core/network/failure.dart';
import 'package:aljawaa/features/home/domain/entities/club_event.dart';
import 'package:aljawaa/features/home/domain/entities/home_feed.dart';
import 'package:aljawaa/features/home/domain/repositories/home_repository.dart';
import 'package:aljawaa/features/matches/domain/repositories/matches_repository.dart';
import 'package:aljawaa/features/news/domain/entities/news_category.dart';
import 'package:aljawaa/features/news/domain/entities/news_post.dart';
import 'package:aljawaa/features/news/domain/repositories/news_repository.dart';
import 'package:aljawaa/features/club_info/data/club_info_defaults.dart';
import 'package:aljawaa/features/club_info/domain/entities/club_profile.dart';
import 'package:aljawaa/features/club_info/domain/repositories/club_info_repository.dart';
import 'package:aljawaa/features/squad/domain/entities/club_member.dart';
import 'package:aljawaa/features/squad/domain/entities/member_group.dart';
import 'package:aljawaa/features/squad/domain/repositories/squad_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeHomeRepository implements HomeRepository {
  @override
  Future<Either<Failure, HomeFeed>> fetchHomeFeed() async {
    return const Right(
      HomeFeed(
        news: [],
        events: [],
        products: [],
        teams: [],
        memberships: [],
        contact: ContactInfo(
          address: 'SA',
          phone: '00',
          email: 'info@test.com',
          hours: '8-10',
        ),
        contactTitle: 'تواصل معنا',
        statsYears: 'سنة من العطاء',
        statsClients: 'عميل سعيد',
        heroBadge: 'الرياض الخضراء',
        heroTitle: 'نادي الرياض الخضراء',
        heroBody: 'اختبار محتوى الواجهة الرئيسية',
        sportsTitle: 'الرياضات',
        sportsBody: 'اختبار قسم الرياضات',
      ),
    );
  }
}

class _FakeNewsRepository implements NewsRepository {
  @override
  Future<Either<Failure, List<NewsCategory>>> fetchCategories() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, NewsPost>> fetchPost(int id) async {
    return const Left(NotFoundFailure());
  }

  @override
  Future<Either<Failure, List<NewsPost>>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
  }) async {
    return const Right([]);
  }
}

class _FakeMatchesRepository implements MatchesRepository {
  @override
  Future<Either<Failure, List<ClubEvent>>> fetchEvents() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, ClubEvent>> fetchEvent(int id) async {
    return const Left(NotFoundFailure());
  }
}

class _FakeClubInfoRepository implements ClubInfoRepository {
  @override
  Future<Either<Failure, ClubProfile>> fetchClubProfile() async {
    return const Right(ClubInfoDefaults.profile);
  }
}

class _FakeSquadRepository implements SquadRepository {
  @override
  Future<Either<Failure, List<MemberGroup>>> fetchGroups() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, ClubMember>> fetchMember(int id) async {
    return const Left(NotFoundFailure());
  }

  @override
  Future<Either<Failure, List<ClubMember>>> fetchMembers({
    int? groupId,
    String? search,
  }) async {
    return const Right([]);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await sl.reset();
    await configureDependencies();
    sl
      ..unregister<HomeRepository>()
      ..registerLazySingleton<HomeRepository>(_FakeHomeRepository.new)
      ..unregister<NewsRepository>()
      ..registerLazySingleton<NewsRepository>(_FakeNewsRepository.new)
      ..unregister<SquadRepository>()
      ..registerLazySingleton<SquadRepository>(_FakeSquadRepository.new)
      ..unregister<MatchesRepository>()
      ..registerLazySingleton<MatchesRepository>(_FakeMatchesRepository.new)
      ..unregister<ClubInfoRepository>()
      ..registerLazySingleton<ClubInfoRepository>(_FakeClubInfoRepository.new);
  });

  testWidgets('app boots in Arabic RTL shell', (tester) async {
    await tester.pumpWidget(const AlJawaaApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('الرياض الخضراء'), findsWidgets);
    expect(find.byType(Image), findsWidgets);
  });
}
