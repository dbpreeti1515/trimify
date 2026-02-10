class SuggestionModel {
  String? status;
  String? message;
  List<SuggestionDataModel>? data;

  SuggestionModel({this.status, this.message, this.data});

  SuggestionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <SuggestionDataModel>[];
      json['data'].forEach((v) {
        data!.add(new SuggestionDataModel.fromJson(v));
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

class SuggestionDataModel {
  int? id;
  String? title;

  SuggestionDataModel({this.id, this.title});

  SuggestionDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;

    return data;
  }
}
