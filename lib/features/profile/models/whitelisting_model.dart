class WhiteListingModel {
  String? status;
  String? message;
  List<WhitelistingData>? data; // Changed from List<Data> to List<WhitelistingData>

  WhiteListingModel({this.status, this.message, this.data});

  WhiteListingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <WhitelistingData>[]; // Changed here
      json['data'].forEach((v) {
        data!.add(new WhitelistingData.fromJson(v)); // Changed here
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

class WhitelistingData { // Renamed from Data to WhitelistingData
  int? id;
  String? title;
  String? pdfUrl;

  WhitelistingData({this.id, this.title, this.pdfUrl});

  WhitelistingData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    pdfUrl = json['pdf_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['pdf_url'] = this.pdfUrl;
    return data;
  }
}