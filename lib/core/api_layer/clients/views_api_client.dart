
import '../../config/environment.dart';
import '../dio/dio_client.dart';

class ViewsApiClient extends DioClient {
  ViewsApiClient()
      : super(
          baseUrl: Environment.instance.viewsBaseUrl,
          isAuthenticatorRequired: false,
        );
}
