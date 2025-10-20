import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:injectable/injectable.dart';
@injectable
class HomeCubitState {
  final BaseApiState categoriesApi;
  final BaseApiState productsApi;

  HomeCubitState({
    required this.categoriesApi,
    required this.productsApi,
  });

  HomeCubitState.initial()
      : categoriesApi = BaseLoadingState(),
        productsApi = BaseLoadingState();

  HomeCubitState copyWith({
    BaseApiState? categoriesApi,
    BaseApiState? productsApi,
  }) {
    return HomeCubitState(
      categoriesApi: categoriesApi ?? this.categoriesApi,
      productsApi: productsApi ?? this.productsApi,
    );
  }
}
