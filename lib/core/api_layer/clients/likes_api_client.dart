
import '../../config/environment.dart';
import '../dio/dio_client.dart';

class LikesApiClient extends DioClient {
  LikesApiClient()
      : super(
          baseUrl: Environment.instance.likesBaseUrl,
          isAuthenticatorRequired: false,
        );
}
