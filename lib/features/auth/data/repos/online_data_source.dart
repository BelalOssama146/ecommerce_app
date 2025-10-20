import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/features/auth/domain/models/auth_response_entity.dart';
import '../../../../core/utils/app_error.dart';

abstract class OnlineDataSource{
  Future<Either<Failure,AuthResponseEntity>> login(String email, String password);
  Future<Either<Failure,AuthResponseEntity>> register(String name, String email,
      String password,String rePassword, String phoneNum);
}