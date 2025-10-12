import 'package:ecommerce_app/core/utils/base_api_state.dart';

class SignUpViewModelState{
  late BaseApiState registerState;
  SignUpViewModelState(this.registerState);

  SignUpViewModelState.initial() {
    registerState = BaseIdleState();
  }
}