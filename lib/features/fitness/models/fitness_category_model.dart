class FitnessCategoryModel {
  String? status;
  String? message;
  FitnessCategory? fitnessCategory;

  FitnessCategoryModel({this.status, this.message, this.fitnessCategory});

  FitnessCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    fitnessCategory =
        json['data'] != null ? FitnessCategory.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (fitnessCategory != null) {
      data['data'] = fitnessCategory!.toJson();
    }
    return data;
  }

  // Static empty method
  static FitnessCategoryModel empty() {
    return FitnessCategoryModel();
  }

  @override
  String toString() {
    return 'FitnessCategoryModel(status: $status, message: $message, fitnessCategory: $fitnessCategory)';
  }
}

class FitnessCategory {
  String? categoryHeading;
  String? categorySubHeading;
  String? categoryBgImage;
  List<Programs>? programs;
  Sessions? sessions;

  FitnessCategory(
      {this.categoryHeading,
      this.categorySubHeading,
      this.categoryBgImage,
      this.programs,
      this.sessions});

  FitnessCategory.fromJson(Map<String, dynamic> json) {
    categoryHeading = json['category_heading'];
    categorySubHeading = json['category_subHeading'];
    categoryBgImage = json['category_bgImage'];
    if (json['programs'] != null) {
      programs = <Programs>[];
      json['programs'].forEach((v) {
        programs!.add(Programs.fromJson(v));
      });
    }
    sessions =
        json['sessions'] != null ? Sessions.fromJson(json['sessions']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['category_heading'] = categoryHeading;
    data['category_subHeading'] = categorySubHeading;
    data['category_bgImage'] = categoryBgImage;
    if (programs != null) {
      data['programs'] = programs!.map((v) => v.toJson()).toList();
    }
    if (sessions != null) {
      data['sessions'] = sessions!.toJson();
    }
    return data;
  }

  // Static empty method
  static FitnessCategory empty() {
    return FitnessCategory();
  }

  @override
  String toString() {
    return 'FitnessCategory(categoryHeading: $categoryHeading, categorySubHeading: $categorySubHeading, categoryBgImage: $categoryBgImage, programs: $programs, sessions: $sessions)';
  }
}

class Programs {
  int? id;
  String? heading;
  String? subHeading;
  String? html;

  Programs({this.id, this.heading, this.subHeading, this.html});

  Programs.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    heading = json['heading'];
    subHeading = json['subHeading'];
    html = json['html'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['heading'] = heading;
    data['subHeading'] = subHeading;
    data['html'] = html;
    return data;
  }

  // Static empty method
  static Programs empty() {
    return Programs();
  }

  @override
  String toString() {
    return 'Programs(id: $id, heading: $heading, subHeading: $subHeading, html: $html)';
  }
}

class Sessions {
  String? title;
  List<SessionPrograms>? sessionPrograms;

  Sessions({this.title, this.sessionPrograms});

  Sessions.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    if (json['session_programs'] != null) {
      sessionPrograms = <SessionPrograms>[];
      json['session_programs'].forEach((v) {
        sessionPrograms!.add(SessionPrograms.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    if (sessionPrograms != null) {
      data['session_programs'] =
          sessionPrograms!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  // Static empty method
  static Sessions empty() {
    return Sessions();
  }

  @override
  String toString() {
    return 'Sessions(title: $title, sessionPrograms: $sessionPrograms)';
  }
}

class SessionPrograms {
  int? id;
  String? heading;
  String? subHeading;

  SessionPrograms({this.id, this.heading, this.subHeading});

  SessionPrograms.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    heading = json['heading'];
    subHeading = json['subHeading'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['heading'] = heading;
    data['subHeading'] = subHeading;
    return data;
  }

  // Static empty method
  static SessionPrograms empty() {
    return SessionPrograms();
  }

  @override
  String toString() {
    return 'SessionPrograms(id: $id, heading: $heading, subHeading: $subHeading)';
  }
}
