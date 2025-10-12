import 'package:ecommerce_app/features/auth/domain/entities/auth_response_entity.dart';

abstract class BaseApiState{}
class BaseIdleState extends BaseApiState{}
class BaseLoadingState extends BaseApiState{}
class BaseSuccessState<T> extends BaseApiState{
  AuthResponseEntity data;
  BaseSuccessState({required this.data});
}
class BaseErrorState extends BaseApiState{
  String errorMessage;
  BaseErrorState(this.errorMessage);
}