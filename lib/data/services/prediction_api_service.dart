import 'package:dio/dio.dart';
import 'package:dio_cli/data/mapper/prediction_mapper.dart';
import 'package:dio_cli/data/models/prediction_model.dart';
import 'package:dio_cli/domain/entites/prediction_request.dart';

class PredictionApiService {
  // Prediction API service implementation
  final Dio dio;
  PredictionApiService(this.dio);

  Future<PredictionModel> predict(PredictionRequest request) async {
    final dto = PredictionMapper.toDto(request);

    final response = await dio.post('/predict', data: dto.toJson());

    if (response.statusCode == 200) {
      return PredictionModel.fromJson(response.data);
    } else {
      throw Exception('Failed to load prediction');
    }
  }
}
