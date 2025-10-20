
import '../../../../../core/utils/base_api_state.dart';

class SignInViewModelState {
  late BaseApiState loginState;
  SignInViewModelState(this.loginState);
  SignInViewModelState.initial() {
    loginState = BaseIdleState();
  }
}