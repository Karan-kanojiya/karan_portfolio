

import 'package:get_it/get_it.dart';

import '../../core/api_layer/clients/videos_api_client.dart';
import '../../core/api_services/videos_api_service/videos_api_service.dart';
import '../../features/videos/bloc/videos_bloc.dart';
import '../../features/videos/repos/videos_repo.dart';

class AppDependencyInjection {
  static final getIt = GetIt.instance;

  static void initDiServices() {
    initDiApiServices();
    initDiApiClients();
    initDiBlocs();
    initRepos();
  }

  static void initDiApiClients() {
    getIt.registerLazySingleton<VideosApiClient>(() => VideosApiClient());
  }

  static void initDiBlocs() {
    getIt.registerLazySingleton<VideosBloc>(
        () => VideosBloc(getIt.get<VideosRepo>()));
  }

  static void initRepos() {
    getIt.registerLazySingleton<VideosRepo>(
        () => VideosRepo(videosApiService: getIt.get<VideosApiService>()));
  }

  static void initDiApiServices() {
    getIt.registerLazySingleton<VideosApiService>(
        () => VideosApiService(videosApiClient: getIt.get<VideosApiClient>()));
  }
}
