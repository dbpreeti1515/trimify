class PromptModel {
  final String? status;
  final String? message;
  final String? data;

  PromptModel({
    this.status,
    this.message,
    this.data,
  });

  factory PromptModel.fromJson(Map<String, dynamic> json) {
    return PromptModel(
      status: json['status'],
      message: json['message'],
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data,
    };
  }
}
