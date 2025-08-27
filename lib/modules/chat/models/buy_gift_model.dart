class BuyGiftModel {
  bool? status;
  String? message;
  Data? data;

  BuyGiftModel({this.status, this.message, this.data});

  BuyGiftModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  String? id;
  String? giftId;
  int? amount;
  String? currency;
  String? paymentStatus;
  String? userId;
  String? transactionId;

  Data(
      {this.id,
      this.giftId,
      this.amount,
      this.currency,
      this.paymentStatus,
      this.userId,
      this.transactionId});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    giftId = json['giftId'];
    amount = json['amount'];
    currency = json['currency'];
    paymentStatus = json['paymentStatus'];
    userId = json['userId'];
    transactionId = json['transactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['giftId'] = giftId;
    data['amount'] = amount;
    data['currency'] = currency;
    data['paymentStatus'] = paymentStatus;
    data['userId'] = userId;
    data['transactionId'] = transactionId;
    return data;
  }
}
