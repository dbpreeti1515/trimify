class WeightDataListModel {
  String? status;
  String? message;
  Data? data;

  WeightDataListModel({this.status, this.message, this.data});

  WeightDataListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Today? today;
  List<LastWeek>? lastWeek;

  Data({this.today, this.lastWeek});

  Data.fromJson(Map<String, dynamic> json) {
    today = json['today'] != null ? new Today.fromJson(json['today']) : null;
    if (json['last_week'] != null) {
      lastWeek = <LastWeek>[];
      json['last_week'].forEach((v) {
        lastWeek!.add(new LastWeek.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.today != null) {
      data['today'] = this.today!.toJson();
    }
    if (this.lastWeek != null) {
      data['last_week'] = this.lastWeek!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Today {
  int? id;
  double? weight;
  String? unit;
  String? updatedAt;

  Today({this.id, this.weight, this.unit, this.updatedAt});
  Today.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    weight = json['weight'] != null ? (json['weight'] is int ? (json['weight'] as int).toDouble() : json['weight']) : null;
    unit = json['unit'];
    updatedAt = json['updated_at'];
  }
  bool get isEmpty =>
      id == null && weight == null && unit == null && updatedAt == null;
  // Today.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   weight = json['weight'];
  //   unit = json['unit'];
  //   updatedAt = json['updated_at'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['weight'] = this.weight;
    data['unit'] = this.unit;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class LastWeek {
  String? date;
  String? day;
  double? weightKg;
  String? unit;
  LastWeek({this.date, this.day, this.weightKg, this.unit});
  LastWeek.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    day = json['day'];
    weightKg = json['weight_kg'] != null ? (json['weight_kg'] is int ? (json['weight_kg'] as int).toDouble() : json['weight_kg']) : null;
    unit = json['unit'];
  }

  // LastWeek.fromJson(Map<String, dynamic> json) {
  //   date = json['date'];
  //   day = json['day'];
  //   weightKg = json['weight_kg'];
  //   unit = json['unit'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['day'] = this.day;
    data['weight_kg'] = this.weightKg;
    data['unit'] = this.unit;
    return data;
  }
}