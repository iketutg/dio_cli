class PredictionRequestDto {
  final String dob;
  final String focus;

  PredictionRequestDto({required this.dob, required this.focus});

  Map<String, dynamic> toJson() {
    return {'dob': dob, 'focus': focus};
  }
}
