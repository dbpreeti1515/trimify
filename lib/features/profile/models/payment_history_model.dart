class PaymentHistoryModel {
  String? status;
  String? message;
  List<Data>? data;

  PaymentHistoryModel({this.status, this.message, this.data});

  PaymentHistoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  String? transactionId;
  String? amount;
  String? currency;
  String? status;
  String? purchasedOn;
  String? planTitle;
  String? duration;
  String? invoiceUrl;

  Data(
      {this.transactionId,
        this.amount,
        this.currency,
        this.status,
        this.purchasedOn,
        this.planTitle,
        this.duration,
        this.invoiceUrl});

  Data.fromJson(Map<String, dynamic> json) {
    transactionId = json['transaction_id'];
    amount = json['amount'];
    currency = json['currency'];
    status = json['status'];
    purchasedOn = json['purchased_on'];
    planTitle = json['plan_title'];
    duration = json['duration'];
    invoiceUrl = json['invoice_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['transaction_id'] = this.transactionId;
    data['amount'] = this.amount;
    data['currency'] = this.currency;
    data['status'] = this.status;
    data['purchased_on'] = this.purchasedOn;
    data['plan_title'] = this.planTitle;
    data['duration'] = this.duration;
    data['invoice_url'] = this.invoiceUrl;
    return data;
  }
}