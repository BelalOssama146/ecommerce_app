import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductCubitState{
  late BaseApiState productApiState;

  ProductCubitState({required this.productApiState});

  ProductCubitState.initial(){
    productApiState = BaseLoadingState();
  }

  ProductCubitState copyWith({BaseApiState? productApiState}) =>
     ProductCubitState(
      productApiState: productApiState ?? this.productApiState);
}