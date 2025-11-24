import 'cart_dm.dart';
class CartResponse {
  CartResponse({
      this.status, 
      this.numOfCartItems, 
      this.cartId, 
      this.data,});

  CartResponse.fromJson(dynamic json) {
    status = json['status'];
    numOfCartItems = json['numOfCartItems'];
    cartId = json['cartId'];
    data = json['data'] != null ? CartDM.fromJson(json['data']) : null;
  }
  String? status;
  int? numOfCartItems;
  String? cartId;
  CartDM? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['numOfCartItems'] = numOfCartItems;
    map['cartId'] = cartId;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

