class SubscriptionModel {
  String? status;
  String? message;
  List<Data>? data;

  SubscriptionModel({this.status, this.message, this.data});

  SubscriptionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? subtitle;
  String? price;
  String? duration;
  String? features;
  bool? isPlanActive;

  Data(
      {this.id,
        this.title,
        this.subtitle,
        this.price,
        this.duration,
        this.features,
        this.isPlanActive});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    subtitle = json['subtitle'];
    price = json['price'];
    duration = json['duration'];
    features = json['features'];
    isPlanActive = json['isPlanActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['subtitle'] = this.subtitle;
    data['price'] = this.price;
    data['duration'] = this.duration;
    data['features'] = this.features;
    data['isPlanActive'] = this.isPlanActive;
    return data;
  }
}