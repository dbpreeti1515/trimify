class MealReminderModel {
  String? status;
  Data? data;

  MealReminderModel({this.status, this.data});

  MealReminderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? nextMeal;

  Data({this.nextMeal});

  Data.fromJson(Map<String, dynamic> json) {
    nextMeal = json['nextMeal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nextMeal'] = nextMeal;
    return data;
  }
}
