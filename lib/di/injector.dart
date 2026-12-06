import 'package:get_it/get_it.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:yellow_flowers/core/analytics_service.dart';
import 'package:yellow_flowers/core/firebase_messaging_service.dart';
import 'package:yellow_flowers/core/firestore_sync_service.dart';
import 'package:yellow_flowers/core/home_widget_service.dart';
import 'package:yellow_flowers/core/notification_service.dart';
import 'package:yellow_flowers/core/personalization_service.dart';
import 'package:yellow_flowers/core/tts/tts_service.dart';
import 'package:yellow_flowers/data/music_service/firebase_music_service.dart';
import 'package:yellow_flowers/features/garden/data/comfort_preferences.dart';
import 'package:yellow_flowers/features/garden/data/garden_service.dart';
import 'package:yellow_flowers/features/mandala/data/mandala_store.dart';
import 'package:yellow_flowers/features/music/bloc/music_bloc.dart';
import 'package:yellow_flowers/features/music/data/datasource/music_local_datasource.dart';
import 'package:yellow_flowers/features/music/data/datasource/music_remote_datasource.dart';
import 'package:yellow_flowers/features/music/data/repository/music_remote_repository.dart';
import 'package:yellow_flowers/features/music/data/repository/music_repository_impl.dart';
import 'package:yellow_flowers/features/music/domain/repositories/music_repository.dart';
import 'package:yellow_flowers/features/music/domain/usecases/get_current_position.dart';
import 'package:yellow_flowers/features/music/domain/usecases/get_daily_recommendation.dart';
import 'package:yellow_flowers/features/music/domain/usecases/get_position_stream.dart';
import 'package:yellow_flowers/features/music/domain/usecases/get_songs_by_mood.dart';
import 'package:yellow_flowers/features/music/domain/usecases/pause_song.dart';
import 'package:yellow_flowers/features/music/domain/usecases/play_song.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  sl.registerLazySingleton<AudioPlayer>(() => AudioPlayer());

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);
  sl.registerSingleton<ComfortPreferences>(ComfortPreferences(prefs));
  sl.registerSingleton<PersonalizationService>(PersonalizationService(prefs));
  sl.registerSingleton<GardenService>(GardenService(prefs));
  sl.registerSingleton<MandalaStore>(MandalaStore(prefs));
  sl.registerSingleton<HomeWidgetService>(
      HomeWidgetService(sl<PersonalizationService>(), sl<GardenService>()));
  sl.registerSingleton<NotificationService>(
      NotificationService(prefs, sl<GardenService>()));
  sl.registerSingleton<AnalyticsService>(AnalyticsService());
  sl.registerSingleton<FirebaseMessagingService>(
      FirebaseMessagingService(sl<NotificationService>().plugin));
  sl.registerLazySingleton<FirestoreSyncService>(() => FirestoreSyncService());

  // Services
  sl.registerLazySingleton<FirebaseMusicService>(() => FirebaseMusicService());

  // Guarded registration for TTS to avoid duplicate registration errors during hot reload
  if (!sl.isRegistered<TtsService>()) {
    sl.registerLazySingleton<TtsService>(() => TtsService());
  }

  // Data sources
  sl.registerLazySingleton<MusicLocalDataSource>(
      () => MusicLocalDataSourceImpl(sharedPreferences: sl()));
  sl.registerLazySingleton<MusicRemoteDataSource>(
      () => MusicRemoteDataSourceImpl(audioPlayer: sl(), musicService: sl()));

  // Legacy repository
  sl.registerLazySingleton<MusicRemoteRepository>(
      () => MusicRemoteRepositoryImpl(dataSource: sl()));

  // Domain repository wrapper
  sl.registerLazySingleton<MusicRepository>(
      () => MusicRepositoryImpl(remote: sl(), local: sl()));

  // Use cases
  sl.registerFactory(() => GetSongsByMoodUseCase(sl()));
  sl.registerFactory(() => GetDailyRecommendationUseCase(sl()));
  sl.registerFactory(() => PlaySongUseCase(sl()));
  sl.registerFactory(() => PauseSongUseCase(sl()));
  sl.registerFactory(() => GetPositionStreamUseCase(sl()));
  sl.registerFactory(() => GetCurrentPositionUseCase(sl()));

  // Presentation (Bloc)
  sl.registerFactory(() => MusicBloc(
        repository: sl(),
        getSongsByMoodUseCase:
            sl.isRegistered<GetSongsByMoodUseCase>() ? sl() : null,
        getDailyRecommendationUseCase:
            sl.isRegistered<GetDailyRecommendationUseCase>() ? sl() : null,
        playSongUseCase: sl.isRegistered<PlaySongUseCase>() ? sl() : null,
        pauseSongUseCase: sl.isRegistered<PauseSongUseCase>() ? sl() : null,
        getPositionStreamUseCase:
            sl.isRegistered<GetPositionStreamUseCase>() ? sl() : null,
      ));
}
