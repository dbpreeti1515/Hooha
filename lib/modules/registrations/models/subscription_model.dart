class SubscriptionPlanModel {
  bool? status;
  String? message;
  List<SubscriptionData>? data;

  SubscriptionPlanModel({this.status, this.message, this.data});

  SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <SubscriptionData>[];
      json['data'].forEach((v) {
        data!.add(SubscriptionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubscriptionData {
  String? id;
  String? planName;
  List<String>? features;
  bool? isActive;
  List<PlanDurations>? planDurations;
  bool? superLike;
  bool? boostYourProfile;

  SubscriptionData({
    this.id,
    this.planName,
    this.features,
    this.isActive,
    this.planDurations,
    this.superLike,
    this.boostYourProfile,
  });

  SubscriptionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    planName = json['planName'];
    features = json['features'] != null ? List<String>.from(json['features']) : [];
    isActive = json['isActive'];
    if (json['planDurations'] != null) {
      planDurations = <PlanDurations>[];
      json['planDurations'].forEach((v) {
        planDurations!.add(PlanDurations.fromJson(v));
      });
    }
    superLike = json['superLike'];
    boostYourProfile = json['boostYourProfile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['planName'] = planName;
    data['features'] = features;
    data['isActive'] = isActive;
    if (planDurations != null) {
      data['planDurations'] =
          planDurations!.map((v) => v.toJson()).toList();
    }
    data['superLike'] = superLike;
    data['boostYourProfile'] = boostYourProfile;
    return data;
  }
}

class PlanDurations {
  String? duration;
  String? price;
  String? currency;

  PlanDurations({this.duration, this.price, this.currency});

  PlanDurations.fromJson(Map<String, dynamic> json) {
    duration = json['duration'];
    price = json['price'];
    currency = json['currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['duration'] = duration;
    data['price'] = price;
    data['currency'] = currency;
    return data;
  }
}
