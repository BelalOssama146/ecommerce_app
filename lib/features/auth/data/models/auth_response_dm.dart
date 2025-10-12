
import 'package:ecommerce_app/features/auth/data/models/user_dm.dart';
import 'package:ecommerce_app/features/auth/domain/entities/auth_response_entity.dart';

class AuthResponse extends AuthResponseEntity {

      AuthResponse({
        super.message,
        super.user,
        super.token,
        super.statusMsg
      });

  AuthResponse.fromJson(dynamic json) {
    message = json['message'];
    statusMsg = json['statusMsg'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
    token = json['token'];
  }

AuthResponse copyWith({
  String? message,
  UserModel? user,
  String? token,
}) =>
    AuthResponse(
      message: message ?? this.message,
      user: user ?? this.user,
      token: token ?? this.token,
);


}
