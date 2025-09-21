import 'package:ecommerce_app/features/auth/domain/use_cases/login_use_case.dart';

class SignInViewModel{
  LoginUseCase loginUseCase;
  SignInViewModel(this.loginUseCase);

}

///Widget >>>> ViewModel>>>>Domain(optinal) == UseCases >>>> Repository >>>> (Online Source || Offline Source)