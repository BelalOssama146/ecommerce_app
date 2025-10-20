
import 'package:ecommerce_app/features/auth/domain/models/user_entity.dart';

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

