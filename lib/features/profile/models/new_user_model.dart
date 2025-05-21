class NewUserModel {
  String? status;
  String? message;
  Data? data;

  NewUserModel({this.status, this.message, this.data});

  NewUserModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? subadminId;
  bool? notificationStatus;
  String? firstName;
  String? lastName;
  String? email;
  String? mobileNo;
  String? dob;
  String? weight;
  String? weightUnit;
  String? height;
  String? heightUnit;
  String? gender;
  String? profileImage;
  String? waterGoal;
  String? caloriesGoal;
  String? carbsGoal;
  String? fatGoal;
  String? proteinGoal;
  String? status;
  String? timezone;
  String? fluidRestrictions;
  String? fluidQuantity;
  String? weightGoal;
  String? weightGoalUnit;
  String? mainGoal;
  String? bodyShape;
  String? bodyShapeGoal;
  String? idealWeightPeriod;
  String? fitnessLevel;
  String? vegetarian;
  String? plan;
  String? planExpiry;
  String? paid;
  String? createdDate;
  String? weightShowInLbs;
  String? heightShowInFt;

  Data(
      {this.id,
        this.subadminId,
        this.notificationStatus,
        this.firstName,
        this.lastName,
        this.email,
        this.mobileNo,
        this.dob,
        this.weight,
        this.weightUnit,
        this.height,
        this.heightUnit,
        this.gender,
        this.profileImage,
        this.waterGoal,
        this.caloriesGoal,
        this.carbsGoal,
        this.fatGoal,
        this.proteinGoal,
        this.status,
        this.timezone,
        this.fluidRestrictions,
        this.fluidQuantity,
        this.weightGoal,
        this.weightGoalUnit,
        this.mainGoal,
        this.bodyShape,
        this.bodyShapeGoal,
        this.idealWeightPeriod,
        this.fitnessLevel,
        this.vegetarian,
        this.plan,
        this.planExpiry,
        this.paid,
        this.createdDate,
        this.weightShowInLbs,
        this.heightShowInFt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subadminId = json['subadmin_id'];
    notificationStatus = json['notification_status'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    mobileNo = json['mobileNo'];
    dob = json['dob'];
    weight = json['weight'];
    weightUnit = json['weight_unit'];
    height = json['height'];
    heightUnit = json['height_unit'];
    gender = json['gender'];
    profileImage = json['profile_image'];
    waterGoal = json['water_goal'];
    caloriesGoal = json['calories_goal'];
    carbsGoal = json['carbs_goal'];
    fatGoal = json['fat_goal'];
    proteinGoal = json['protein_goal'];
    status = json['status'];
    timezone = json['timezone'];
    fluidRestrictions = json['fluid_restrictions'];
    fluidQuantity = json['fluid_quantity'];
    weightGoal = json['weight_goal'];
    weightGoalUnit = json['weight_goal_unit'];
    mainGoal = json['main_goal'];
    bodyShape = json['body_shape'];
    bodyShapeGoal = json['body_shape_goal'];
    idealWeightPeriod = json['ideal_weight_period'];
    fitnessLevel = json['fitness_level'];
    vegetarian = json['vegetarian'];
    plan = json['plan'];
    planExpiry = json['plan_expiry'];
    paid = json['paid'];
    createdDate = json['created_date'];
    weightShowInLbs = json['weight_show_in_lbs'];
    heightShowInFt = json['height_show_in_ft'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['subadmin_id'] = this.subadminId;
    data['notification_status'] = this.notificationStatus;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['email'] = this.email;
    data['mobileNo'] = this.mobileNo;
    data['dob'] = this.dob;
    data['weight'] = this.weight;
    data['weight_unit'] = this.weightUnit;
    data['height'] = this.height;
    data['height_unit'] = this.heightUnit;
    data['gender'] = this.gender;
    data['profile_image'] = this.profileImage;
    data['water_goal'] = this.waterGoal;
    data['calories_goal'] = this.caloriesGoal;
    data['carbs_goal'] = this.carbsGoal;
    data['fat_goal'] = this.fatGoal;
    data['protein_goal'] = this.proteinGoal;
    data['status'] = this.status;
    data['timezone'] = this.timezone;
    data['fluid_restrictions'] = this.fluidRestrictions;
    data['fluid_quantity'] = this.fluidQuantity;
    data['weight_goal'] = this.weightGoal;
    data['weight_goal_unit'] = this.weightGoalUnit;
    data['main_goal'] = this.mainGoal;
    data['body_shape'] = this.bodyShape;
    data['body_shape_goal'] = this.bodyShapeGoal;
    data['ideal_weight_period'] = this.idealWeightPeriod;
    data['fitness_level'] = this.fitnessLevel;
    data['vegetarian'] = this.vegetarian;
    data['plan'] = this.plan;
    data['plan_expiry'] = this.planExpiry;
    data['paid'] = this.paid;
    data['created_date'] = this.createdDate;
    data['weight_show_in_lbs'] = this.weightShowInLbs;
    data['height_show_in_ft'] = this.heightShowInFt;
    return data;
  }
}