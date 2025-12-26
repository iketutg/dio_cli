import 'package:dio_cli/core/dio_client.dart';
import 'package:dio_cli/data/services/prediction_api_service.dart';
import 'package:dio_cli/domain/usecase/prediction_usecase.dart';
import 'package:dio_cli/presentation/pages/predection_form_page.dart';
import 'package:dio_cli/presentation/viewmodel/prediction_view_model.dart';
import 'package:flutter/material.dart';

// Future<void> main() async {
//   final dioClient = DioClient();
//   final dio = dioClient.create();
//   final predictionApiService = PredictionApiService(dio);
//   final predictionUseCase = PredictionUsecase(predictionApiService);

//   // contoh penggunaan
//   //1. membuat request prediksi
//   final request = PredictionRequest(dob: DateTime(1995, 8, 12), focus: PredictionFocus.karir);

//   //2. menjalankan use case prediksi
//   final result = await predictionUseCase.execute(request);

//   //3. menampilkan hasil prediksi
//   print('Zodiac: ${result.zodiac}');
//   print('Prediction: ${result.prediction}');
// }

void main() {
  final dioClient = DioClient();
  final dio = dioClient.create();
  final api = PredictionApiService(dio);
  final useCase = PredictionUsecase(api);
  final viewModel = PredictionViewModel(useCase);

  runApp(MaterialApp(home: PredictionFormPage(viewModel: viewModel)));
}
// import 'package:dio/dio.dart';

// final dio = Dio();
// void main() async {
//   var headers = {'Content-Type': 'application/json', 'Authorization': 'Bearer SUPER_SECRET_TOKEN'};
//   //var data = json.encode({"dob": "2002-12-02", "focus": "cinta"});
//   var response = await dio.request(
//     'https://www.bayardong.id/globalinstitute/api/predict',
//     options: Options(method: 'POST', headers: headers),
//     data: {"dob": "2002-12-02", "focus": "cinta"},
//   );

//   if (response.statusCode == 200) {
//     print(response.data);
//   } else {
//     print(response.statusMessage);
//   }
// }
