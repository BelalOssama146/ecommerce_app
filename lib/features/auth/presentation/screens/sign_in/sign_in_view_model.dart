import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/login_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_view_model_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ecommerce_app/features/auth/domain/models/auth_response_entity.dart';

@injectable
 class SignInViewModel extends Cubit<SignInViewModelState>{
  LoginUseCase loginUseCase;
  SignInViewModel(this.loginUseCase):super(SignInViewModelState.initial());

  login(String email, String password)async{
     emit(SignInViewModelState(BaseLoadingState()));
   Either<Failure,AuthResponseEntity> response = await loginUseCase.execute(email, password);
   response.fold(
       ifLeft: (failure){
     emit(SignInViewModelState(BaseErrorState(failure.errorMessage)));
   }, ifRight: (body){
     emit(SignInViewModelState(BaseSuccessState(body)));
   });
  }
}

///Widget >>>> ViewModel>>>>Domain(optinal) == UseCases >>>> Repository >>>> (Online Source || Offline Source)