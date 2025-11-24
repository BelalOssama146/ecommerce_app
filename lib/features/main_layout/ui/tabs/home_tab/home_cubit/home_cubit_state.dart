import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:injectable/injectable.dart';
@injectable
class HomeCubitState {
  late BaseApiState categoriesApi;
  late BaseApiState productsApi;
  late BaseApiState subCategoriesApi;
  CategoryEntity? selectedCategory;

  HomeCubitState({
    required this.categoriesApi,
    required this.productsApi,
    required this.subCategoriesApi,
    required this.selectedCategory
  });

  HomeCubitState.initial(){
    categoriesApi = BaseLoadingState();
    productsApi = BaseLoadingState();
    subCategoriesApi = BaseIdleState();

  }

  HomeCubitState copyWith({
    BaseApiState? categoriesApi,
    BaseApiState? productsApi,
    BaseApiState? subCategoriesApi,
    CategoryEntity? selectedCategory,
  }) {
    return HomeCubitState(
      categoriesApi: categoriesApi ?? this.categoriesApi,
      productsApi: productsApi ?? this.productsApi,
      subCategoriesApi: subCategoriesApi ?? this.subCategoriesApi,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}
