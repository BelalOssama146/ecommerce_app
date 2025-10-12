import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/auth/domain/entities/auth_response_entity.dart';
import 'package:ecommerce_app/features/auth/domain/use_cases/register_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_view_model_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpViewModel extends Cubit<SignUpViewModelState>{
    RegisterUseCase registerUseCase;
    SignUpViewModel(this.registerUseCase) : super(SignUpViewModelState.initial());
    final TextEditingController name = TextEditingController();
    final TextEditingController email = TextEditingController();
    final TextEditingController phone = TextEditingController();
    final TextEditingController password = TextEditingController();
    final TextEditingController rePassword = TextEditingController();
    void register() async{
      emit(SignUpViewModelState(BaseLoadingState()));
      Either<Failure,AuthResponseEntity> response =
      await registerUseCase.execute(
          name.text,
          email.text,
          password.text,
          password.text,
          phone.text);
      response.fold(ifLeft: (failure){
        emit(SignUpViewModelState(BaseErrorState(failure.errorMessage)));
      }, ifRight: (body){
        emit(SignUpViewModelState(BaseSuccessState(data: body)));
      });
    }
}