class UserModel {
  String? status;
  String? message;
  User? data;
  String? token;

  UserModel({this.status, this.message, this.data, this.token});

  UserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? User.fromJson(json['data']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['token'] = token;
    return data;
  }

  static UserModel empty() {
    return UserModel();
  }

  @override
  String toString() {
    return 'UserModel(status: $status, message: $message, data: $data, token: $token)';
  }
}

class User {
  int? id;
  int? subadminId;
  String? name;
  String? email;
  String? weight;
  String? height;
  String? gender;
  String? dob;
  String? mobileNumber;
  String? profileImage;
  bool? notificationStatus;
  String? createdAt;
  bool? isPlanActive;

  User({
    this.id,
    this.name,
    this.email,
    this.weight,
    this.height,
    this.gender,
    this.dob,
    this.mobileNumber,
    this.profileImage,
    this.notificationStatus,
    this.subadminId,
    this.createdAt,
    this.isPlanActive,
  });

  User.fromJson(Map<String, dynamic> json) {
    try {
      id = json['id'];
    } catch (e) {
      print('Error parsing id: $e');
    }
    try {
      name = json['name'];
    } catch (e) {
      print('Error parsing name: $e');
    }
    try {
      email = json['email'];
    } catch (e) {
      print('Error parsing email: $e');
    }
    try {
      weight = json['weight'];
    } catch (e) {
      print('Error parsing weight: $e');
    }
    try {
      height = json['height'];
    } catch (e) {
      print('Error parsing height: $e');
    }
    try {
      gender = json['gender'];
    } catch (e) {
      print('Error parsing gender: $e');
    }
    try {
      dob = json['dob'];
    } catch (e) {
      print('Error parsing dob: $e');
    }
    try {
      mobileNumber = json['mobile_number'];
    } catch (e) {
      print('Error parsing mobile_number: $e');
    }
    try {
      profileImage = json['profile_image'];
    } catch (e) {
      print('Error parsing profile_image: $e');
    }
    try {
      notificationStatus = json['notification_status'];
    } catch (e) {
      print('Error parsing notification_status: $e');
    }
    try {
      subadminId = json['subadmin_id'];
    } catch (e) {
      print('Error parsing subadmin_id: $e');
    }
    try {
      createdAt = json['created_date'];
    } catch (e) {
      print('Error parsing created_date: $e');
    }
    try {
      isPlanActive = json['isPlanActive'];
    } catch (e) {
      print('Error parsing isPlanActive: $e');
    }
  }
  // User.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   name = json['name'];
  //   email = json['email'];
  //   weight = json['weight'];
  //   height = json['height'];
  //   gender = json['gender'];
  //   dob = json['dob'];
  //   mobileNumber = json['mobile_number'];
  //   profileImage = json['profile_image'];
  //   notificationStatus = json['notification_status'];
  //   subadminId = json['subadmin_id'];
  //   createdAt = json['created_date'];
  //   isPlanActive = json['isPlanActive'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['weight'] = weight;
    data['height'] = height;
    data['gender'] = gender;
    data['dob'] = dob;
    data['mobile_number'] = mobileNumber;
    data['profile_image'] = profileImage;
    data['notification_status'] = notificationStatus;
    data['subadmin_id'] = subadminId;
    data['created_date'] = createdAt;
    data['isPlanActive'] = isPlanActive;
    return data;
  }

  static User empty() => User();

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, weight: $weight, height: $height, gender: $gender, dob: $dob, mobileNumber: $mobileNumber, profileImage: $profileImage)';
  }
}
