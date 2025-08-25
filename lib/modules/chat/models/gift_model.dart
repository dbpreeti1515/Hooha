class GiftModel {
  bool? status;
  String? message;
  GiftData? data;

  GiftModel({this.status, this.message, this.data});

  GiftModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? GiftData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class GiftData {
  List<NormalGifts>? normalGifts;
  List<SurpriseGifts>? surpriseGifts;

  GiftData({this.normalGifts, this.surpriseGifts});

  GiftData.fromJson(Map<String, dynamic> json) {
    if (json['normalGifts'] != null) {
      normalGifts = <NormalGifts>[];
      json['normalGifts'].forEach((v) {
        normalGifts!.add(NormalGifts.fromJson(v));
      });
    }
    if (json['surpriseGifts'] != null) {
      surpriseGifts = <SurpriseGifts>[];
      json['surpriseGifts'].forEach((v) {
        surpriseGifts!.add(SurpriseGifts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (normalGifts != null) {
      data['normalGifts'] = normalGifts!.map((v) => v.toJson()).toList();
    }
    if (surpriseGifts != null) {
      data['surpriseGifts'] = surpriseGifts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NormalGifts {
  String? id;
  String? giftTitle;
  String? currency;
  int? price;
  String? giftImage;

  NormalGifts(
      {this.id, this.giftTitle, this.currency, this.price, this.giftImage});

  NormalGifts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    giftTitle = json['giftTitle'];
    currency = json['currency'];
    price = json['price'];
    giftImage = json['giftImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['giftTitle'] = giftTitle;
    data['currency'] = currency;
    data['price'] = price;
    data['giftImage'] = giftImage;
    return data;
  }
}

class SurpriseGifts {
  String? id;
  String? giftTitle;
  String? currency;
  int? price;
  int? giftPackOf;
  String? giftImage;

  SurpriseGifts(
      {this.id,
      this.giftTitle,
      this.currency,
      this.price,
      this.giftPackOf,
      this.giftImage});

  SurpriseGifts.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    giftTitle = json['giftTitle'];
    currency = json['currency'];
    price = json['price'];
    giftPackOf = json['giftPackOf'];
    giftImage = json['giftImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['giftTitle'] = giftTitle;
    data['currency'] = currency;
    data['price'] = price;
    data['giftPackOf'] = giftPackOf;
    data['giftImage'] = giftImage;
    return data;
  }
}
