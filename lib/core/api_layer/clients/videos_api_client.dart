

import '../../config/environment.dart';
import '../dio/dio_client.dart';

class VideosApiClient extends DioClient {
  VideosApiClient()
      : super(
          baseUrl: Environment.instance.videosBaseUrl,
          isAuthenticatorRequired: false,
        );
}
