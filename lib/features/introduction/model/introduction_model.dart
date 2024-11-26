// class IntroductionModel {
//   String? html;
//   List<String>? illustrators;

//   IntroductionModel({this.html, this.illustrators});

//   IntroductionModel.fromJson(Map<String, dynamic> json) {
//     html = json['html'];
//     illustrators = json['illustrators'].cast<String>();
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['html'] = html;
//     data['illustrators'] = illustrators;
//     return data;
//   }

//   static IntroductionModel empty() => IntroductionModel();
// }

class IntroductionModel {
  String? html;
  List<String>? illustrators;

  IntroductionModel({this.html, this.illustrators});

  IntroductionModel.fromJson(Map<String, dynamic> json) {
    html = json['html'];
    illustrators = (json['illustrators'] as List<dynamic>?)
            ?.map((item) => item.toString())
            .toList() ??
        [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['html'] = html;
    data['illustrators'] = illustrators;
    return data;
  }

  static IntroductionModel empty() => IntroductionModel();

  @override
  String toString() {
    return 'IntroductionModel(html: $html, illustrators: $illustrators)';
  }
}
