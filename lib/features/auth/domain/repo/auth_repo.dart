import 'package:ecommerce_app/features/auth/domain/entities/auth_response_entity.dart';

import '../../../../core/utils/app_error.dart';
import 'package:dart_either/dart_either.dart';

abstract class AuthRepo {
  Future<Either<Failure,AuthResponseEntity>> login(String email,String password);
  Future<Either<Failure,AuthResponseEntity>> register(String name, String email,
      String password,String rePassword, String phoneNum);
}