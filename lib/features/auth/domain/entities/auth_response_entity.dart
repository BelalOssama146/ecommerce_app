import 'package:ecommerce_app/features/auth/domain/entities/user_entity.dart';

class AuthResponseEntity  {
  AuthResponseEntity({
      this.message,
      this.statusMsg,
      this.user, 
      this.token,});

  String? message;
  String? statusMsg;
  UserEntity? user;
  String? token;


}

