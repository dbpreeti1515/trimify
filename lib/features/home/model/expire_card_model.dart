class ExpireCardModel {
  String? status;
  Data? data;

  ExpireCardModel({this.status, this.data});

  ExpireCardModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? daysLeft;
  String? message;
  bool? isCardVisible;

  Data({this.daysLeft, this.message, this.isCardVisible});

  Data.fromJson(Map<String, dynamic> json) {
    daysLeft = json['days_left'];
    message = json['message'];
    isCardVisible = json['isCardVisible'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['days_left'] = this.daysLeft;
    data['message'] = this.message;
    data['isCardVisible'] = this.isCardVisible;
    return data;
  }
}