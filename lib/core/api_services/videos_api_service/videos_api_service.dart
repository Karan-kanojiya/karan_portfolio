import 'dart:developer';

import 'package:karan_portfolio/core/api_layer/extensions/api_response_parser.dart';

import '../../../features/videos/models/videos_data_ui_model.dart';
import '../../../project/local/db.dart';
import '../../api_layer/api_response.dart';
import '../../api_layer/clients/videos_api_client.dart';


class VideosApiService {
  final VideosApiClient videosApiClient;
  VideosApiService({
    required this.videosApiClient,
  });

  Future<ApiResponse<VideosDataUiModel>> fetchVideos() async {
    try {
      const path = '';

      final response = await videosApiClient.get(path);

      if (response.isSuccessful()) {
        if (response.data.isNull) {
          VideosDataUiModel videosDataUiModel =
              VideosDataUiModel.fromMap(sampleVideoResult);
          return ApiResponse(data: videosDataUiModel);
        } else {
          VideosDataUiModel videosDataUiModel =
              VideosDataUiModel.fromMap(response.data);
          return ApiResponse(data: videosDataUiModel);
        }
      } else {
        VideosDataUiModel videosDataUiModel =
            VideosDataUiModel.fromMap(sampleVideoResult);
        return ApiResponse(data: videosDataUiModel);
      }
    } catch (e) {
      log(e.toString());
      VideosDataUiModel videosDataUiModel =
          VideosDataUiModel.fromMap(sampleVideoResult);
      return ApiResponse(data: videosDataUiModel);
    }
  }
}
