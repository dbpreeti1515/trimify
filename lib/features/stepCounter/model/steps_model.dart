class StepDataModel {
  final String status;
  final String message;
  final StepData? data;

  StepDataModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory StepDataModel.fromJson(Map<String, dynamic> json) {
    return StepDataModel(
      status: json["status"] ?? '',
      message: json["message"] ?? '',
      data: json["data"] != null ? StepData.fromJson(json["data"]) : null,
    );
  }
}

class StepData {
  final int steps;
  final String date;
  final String targetSteps;

  StepData({
    required this.steps,
    required this.date,
    required this.targetSteps,
  });

  factory StepData.fromJson(Map<String, dynamic> json) {
    return StepData(
      steps: int.tryParse(json["steps"].toString()) ?? 0, // safe parse
      date: json["date"] ?? '',
      targetSteps: json["targetSteps"] ?? '',
    );
  }
}
