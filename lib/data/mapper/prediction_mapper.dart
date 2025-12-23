import 'package:dio_cli/data/models/prediction_request_dto.dart';
import 'package:dio_cli/domain/entites/prediction_request.dart';

class PredictionMapper {
  static PredictionRequestDto toDto(PredictionRequest request) {
    return PredictionRequestDto(
      dob: request.dob.toIso8601String().split('T').first,
      focus: request.focus.name,
    );
  }
}
