class WeightRecordGraphModel {
  String? status;
  String? message;
  WeightChartConfig? chartConfig;
  WeightRecordGraphModel({this.status, this.message, this.chartConfig});
  WeightRecordGraphModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    chartConfig = json['chartConfig'] != null
        ? WeightChartConfig.fromJson(json['chartConfig'])
        : null;
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (chartConfig != null) {
      data['chartConfig'] = chartConfig!.toJson();
    }
    return data;
  }
}

class WeightChartConfig {
  int? maxY;
  int? interval;
  List<WeightData>? data;

  WeightChartConfig({this.maxY, this.interval, this.data});

  WeightChartConfig.fromJson(Map<String, dynamic> json) {
    maxY = json['maxY'];
    interval = json['interval'];
    if (json['data'] != null) {
      data = <WeightData>[];
      json['data'].forEach((v) {
        data!.add(WeightData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['maxY'] = maxY;
    data['interval'] = interval;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WeightData {
  String? date;
  String? day;
  num? weight;

  WeightData({this.date, this.day, this.weight});

  WeightData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    day = json['day'];
    weight = json['total_kg'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['day'] = day;
    data['weight'] = weight;
    return data;
  }
}
