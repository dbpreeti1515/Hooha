class GiftModel {
  GiftModel({
    bool? status,
    String? message,
    GiftData? data,
  }) {
    _status = status;
    _message = message;
    _data = data;
  }

  GiftModel.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _data = json['data'] != null ? GiftData.fromJson(json['data']) : null;
  }

  bool? _status;
  String? _message;
  GiftData? _data;

  GiftModel copyWith({
    bool? status,
    String? message,
    GiftData? data,
  }) =>
      GiftModel(
        status: status ?? _status,
        message: message ?? _message,
        data: data ?? _data,
      );

  bool? get status => _status;
  String? get message => _message;
  GiftData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }
}

class GiftData {
  GiftData({
    List<NormalGifts>? normalGifts,
    List<NormalGifts>? normalGiftsForIOSTesting,
    List<SurpriseGifts>? surpriseGifts,
    int? totalSurpriseGiftPacksAvailable,
  }) {
    _normalGifts = normalGifts;
    _normalGiftsForIOSTesting = normalGiftsForIOSTesting;
    _surpriseGifts = surpriseGifts;
    _totalSurpriseGiftPacksAvailable = totalSurpriseGiftPacksAvailable;
  }

  GiftData.fromJson(dynamic json) {
    if (json['normalGifts'] != null) {
      _normalGifts = [];
      json['normalGifts'].forEach((v) {
        _normalGifts?.add(NormalGifts.fromJson(v));
      });
    }

    if (json['normalGiftsForIOSTesting'] != null) {
      _normalGiftsForIOSTesting = [];
      json['normalGiftsForIOSTesting'].forEach((v) {
        _normalGiftsForIOSTesting?.add(NormalGifts.fromJson(v));
      });
    }

    if (json['surpriseGifts'] != null) {
      _surpriseGifts = [];
      json['surpriseGifts'].forEach((v) {
        _surpriseGifts?.add(SurpriseGifts.fromJson(v));
      });
    }

    _totalSurpriseGiftPacksAvailable =
        json['totalSurpriseGiftPacksAvailable'] ?? 0;
  }

  List<NormalGifts>? _normalGifts;
  List<NormalGifts>? _normalGiftsForIOSTesting;
  List<SurpriseGifts>? _surpriseGifts;
  int? _totalSurpriseGiftPacksAvailable;

  GiftData copyWith({
    List<NormalGifts>? normalGifts,
    List<NormalGifts>? normalGiftsForIOSTesting,
    List<SurpriseGifts>? surpriseGifts,
    int? totalSurpriseGiftPacksAvailable,
  }) =>
      GiftData(
        normalGifts: normalGifts ?? _normalGifts,
        normalGiftsForIOSTesting:
            normalGiftsForIOSTesting ?? _normalGiftsForIOSTesting,
        surpriseGifts: surpriseGifts ?? _surpriseGifts,
        totalSurpriseGiftPacksAvailable:
            totalSurpriseGiftPacksAvailable ?? _totalSurpriseGiftPacksAvailable,
      );

  List<NormalGifts>? get normalGifts => _normalGifts;
  List<NormalGifts>? get normalGiftsForIOSTesting => _normalGiftsForIOSTesting;
  List<SurpriseGifts>? get surpriseGifts => _surpriseGifts;
  int? get totalSurpriseGiftPacksAvailable => _totalSurpriseGiftPacksAvailable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_normalGifts != null) {
      map['normalGifts'] = _normalGifts?.map((v) => v.toJson()).toList();
    }
    if (_normalGiftsForIOSTesting != null) {
      map['normalGiftsForIOSTesting'] =
          _normalGiftsForIOSTesting?.map((v) => v.toJson()).toList();
    }
    if (_surpriseGifts != null) {
      map['surpriseGifts'] = _surpriseGifts?.map((v) => v.toJson()).toList();
    }
    map['totalSurpriseGiftPacksAvailable'] = _totalSurpriseGiftPacksAvailable;
    return map;
  }
}

class NormalGifts {
  NormalGifts({
    String? id,
    String? giftTitle,
    String? currency,
    int? price,
    String? giftImage,
  }) {
    _id = id;
    _giftTitle = giftTitle;
    _currency = currency;
    _price = price;
    _giftImage = giftImage;
  }

  NormalGifts.fromJson(dynamic json) {
    _id = json['id'];
    _giftTitle = json['giftTitle'];
    _currency = json['currency'];
    _price = json['price'];
    _giftImage = json['giftImage'];
  }

  String? _id;
  String? _giftTitle;
  String? _currency;
  int? _price;
  String? _giftImage;

  NormalGifts copyWith({
    String? id,
    String? giftTitle,
    String? currency,
    int? price,
    String? giftImage,
  }) =>
      NormalGifts(
        id: id ?? _id,
        giftTitle: giftTitle ?? _giftTitle,
        currency: currency ?? _currency,
        price: price ?? _price,
        giftImage: giftImage ?? _giftImage,
      );

  String? get id => _id;
  String? get giftTitle => _giftTitle;
  String? get currency => _currency;
  int? get price => _price;
  String? get giftImage => _giftImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['giftTitle'] = _giftTitle;
    map['currency'] = _currency;
    map['price'] = _price;
    map['giftImage'] = _giftImage;
    return map;
  }
}

class SurpriseGifts {
  SurpriseGifts({
    String? id,
    String? giftTitle,
    String? currency,
    int? price,
    int? giftPackOf,
    String? giftImage,
    int? userRemainingGifts,
  }) {
    _id = id;
    _giftTitle = giftTitle;
    _currency = currency;
    _price = price;
    _giftPackOf = giftPackOf;
    _giftImage = giftImage;
    _userRemainingGifts = userRemainingGifts;
  }

  SurpriseGifts.fromJson(dynamic json) {
    _id = json['id'];
    _giftTitle = json['giftTitle'];
    _currency = json['currency'];
    _price = json['price'];
    _giftPackOf = json['giftPackOf'];
    _giftImage = json['giftImage'];
    _userRemainingGifts = json['userRemainingGifts'];
  }

  String? _id;
  String? _giftTitle;
  String? _currency;
  int? _price;
  int? _giftPackOf;
  String? _giftImage;
  int? _userRemainingGifts;

  SurpriseGifts copyWith({
    String? id,
    String? giftTitle,
    String? currency,
    int? price,
    int? giftPackOf,
    String? giftImage,
    int? userRemainingGifts,
  }) =>
      SurpriseGifts(
        id: id ?? _id,
        giftTitle: giftTitle ?? _giftTitle,
        currency: currency ?? _currency,
        price: price ?? _price,
        giftPackOf: giftPackOf ?? _giftPackOf,
        giftImage: giftImage ?? _giftImage,
        userRemainingGifts: userRemainingGifts ?? _userRemainingGifts,
      );

  String? get id => _id;
  String? get giftTitle => _giftTitle;
  String? get currency => _currency;
  int? get price => _price;
  int? get giftPackOf => _giftPackOf;
  String? get giftImage => _giftImage;
  int? get userRemainingGifts => _userRemainingGifts;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['giftTitle'] = _giftTitle;
    map['currency'] = _currency;
    map['price'] = _price;
    map['giftPackOf'] = _giftPackOf;
    map['giftImage'] = _giftImage;
    map['userRemainingGifts'] = _userRemainingGifts;
    return map;
  }
}
