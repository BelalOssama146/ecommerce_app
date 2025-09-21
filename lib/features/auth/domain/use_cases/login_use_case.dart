import 'package:ecommerce_app/features/auth/domain/repo/auth_repo.dart';

class LoginUseCase{
  AuthRepo repo;
  LoginUseCase(this.repo);
  void execute(){
      repo.login();
  }
}