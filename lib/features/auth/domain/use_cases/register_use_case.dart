import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utils/app_error.dart';
import 'package:ecommerce_app/features/auth/domain/models/auth_response_entity.dart';
@injectable
class RegisterUseCase{
  AuthRepo repo;
  RegisterUseCase(this.repo);
  Future<Either<Failure,AuthResponseEntity>> execute(String name, String email,
      String password,String rePassword, String phoneNum){
    return repo.register(name, email, password, rePassword, phoneNum);
  }
}