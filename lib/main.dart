import 'package:dio_cli/core/dio_client.dart';
import 'package:dio_cli/data/services/prediction_api_service.dart';
import 'package:dio_cli/domain/entites/prediction_request.dart';
import 'package:dio_cli/domain/usecase/prediction_usecase.dart';

Future<void> main() async {
  final dioClient = DioClient();
  final dio = dioClient.create();
  final predictionApiService = PredictionApiService(dio);
  final predictionUseCase = PredictionUsecase(predictionApiService);

  // contoh penggunaan
  //1. membuat request prediksi
  final request = PredictionRequest(dob: DateTime(1995, 8, 12), focus: PredictionFocus.karir);

  //2. menjalankan use case prediksi
  final result = await predictionUseCase.execute(request);

  //3. menampilkan hasil prediksi
  print('Zodiac: ${result.zodiac}');
  print('Prediction: ${result.prediction}');
}
