import 'package:get_it/get_it.dart';

import '../../features/club_info/data/datasources/club_info_remote_data_source.dart';
import '../../features/club_info/data/repositories/club_info_repository_impl.dart';
import '../../features/club_info/domain/repositories/club_info_repository.dart';
import '../../features/club_info/presentation/cubit/club_info_cubit.dart';
import '../../features/careers/data/datasources/jobs_remote_data_source.dart';
import '../../features/careers/data/repositories/jobs_repository_impl.dart';
import '../../features/careers/domain/repositories/jobs_repository.dart';
import '../../features/careers/presentation/cubit/jobs_cubit.dart';
import '../../features/forms/data/datasources/forms_remote_data_source.dart';
import '../../features/forms/data/repositories/forms_repository_impl.dart';
import '../../features/forms/domain/repositories/forms_repository.dart';
import '../../features/home/data/datasources/app_settings_loader.dart';
import '../../features/home/data/datasources/home_remote_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/matches/data/datasources/matches_remote_data_source.dart';
import '../../features/matches/data/repositories/matches_repository_impl.dart';
import '../../features/matches/domain/repositories/matches_repository.dart';
import '../../features/matches/presentation/cubit/event_detail_cubit.dart';
import '../../features/matches/presentation/cubit/matches_cubit.dart';
import '../../features/memberships/presentation/cubit/memberships_cubit.dart';
import '../../features/news/data/datasources/news_remote_data_source.dart';
import '../../features/news/data/repositories/news_repository_impl.dart';
import '../../features/news/domain/repositories/news_repository.dart';
import '../../features/news/presentation/cubit/news_cubit.dart';
import '../../features/news/presentation/cubit/news_detail_cubit.dart';
import '../../features/squad/data/datasources/squad_remote_data_source.dart';
import '../../features/squad/data/repositories/squad_repository_impl.dart';
import '../../features/squad/domain/repositories/squad_repository.dart';
import '../../features/squad/presentation/cubit/squad_cubit.dart';
import '../../features/squad/presentation/cubit/squad_detail_cubit.dart';
import '../network/dio_client.dart';
import '../network/wordpress_api.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl
    ..registerLazySingleton(createDioClient)
    ..registerLazySingleton(() => WordpressApi(sl()))
    ..registerLazySingleton(() => AppSettingsLoader(sl()))
    ..registerLazySingleton(() => HomeRemoteDataSource(sl(), sl()))
    ..registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(sl()))
    ..registerFactory(() => HomeCubit(sl()))
    ..registerLazySingleton(() => NewsRemoteDataSource(sl()))
    ..registerLazySingleton<NewsRepository>(() => NewsRepositoryImpl(sl()))
    ..registerFactory(() => NewsCubit(sl()))
    ..registerFactory(() => NewsDetailCubit(sl()))
    ..registerLazySingleton(() => SquadRemoteDataSource(sl()))
    ..registerLazySingleton<SquadRepository>(() => SquadRepositoryImpl(sl()))
    ..registerFactory(() => SquadCubit(sl()))
    ..registerFactory(() => SquadDetailCubit(sl()))
    ..registerLazySingleton(() => MatchesRemoteDataSource(sl()))
    ..registerLazySingleton<MatchesRepository>(
      () => MatchesRepositoryImpl(sl()),
    )
    ..registerFactory(() => MatchesCubit(sl()))
    ..registerFactory(() => EventDetailCubit(sl()))
    ..registerFactory(() => MembershipsCubit(sl(), sl()))
    ..registerLazySingleton(() => ClubInfoRemoteDataSource(sl(), sl()))
    ..registerLazySingleton<ClubInfoRepository>(
      () => ClubInfoRepositoryImpl(sl()),
    )
    ..registerFactory(() => ClubInfoCubit(sl()))
    ..registerLazySingleton(() => FormsRemoteDataSource(sl()))
    ..registerLazySingleton<FormsRepository>(() => FormsRepositoryImpl(sl()))
    ..registerLazySingleton(() => JobsRemoteDataSource(sl()))
    ..registerLazySingleton<JobsRepository>(() => JobsRepositoryImpl(sl()))
    ..registerFactory(() => JobsCubit(sl()));
}
