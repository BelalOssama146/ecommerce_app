
import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/usecases/categories_usecase.dart';
import 'package:ecommerce_app/features/main_layout/domain/usecases/most_selling_products_usecase.dart';
import 'package:ecommerce_app/features/main_layout/domain/usecases/sub_category_usecase.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class HomeCubit extends Cubit<HomeCubitState>{
  CategoriesUseCase categoriesUseCase;
  MostSellingProductsUseCase mostSellingProductsUseCase;
  SubCategoryUseCase subCategoryUseCase;
  HomeCubit(this.categoriesUseCase,this.mostSellingProductsUseCase,this.subCategoryUseCase):
        super(HomeCubitState.initial());

  void loadCategories()async{
    emit(state.copyWith(categoriesApi: BaseLoadingState()));
     Either<Failure,List<CategoryEntity>> either = await categoriesUseCase.execute();
     either.fold(
         ifLeft: (failure){
           return emit(state.copyWith(categoriesApi: BaseErrorState(failure.errorMessage)));
         },
         ifRight: (categories){
           return emit(state.copyWith(categoriesApi: BaseSuccessState<List<CategoryEntity>>(categories),
             selectedCategory: categories[0]
           ));
         });
     }
  void loadProducts()async{
    emit(state.copyWith(productsApi: BaseLoadingState()));
    Either<Failure,List<ProductEntity>> either = await mostSellingProductsUseCase.execute();
    either.fold(
        ifLeft: (failure){
          return emit(state.copyWith(productsApi: BaseErrorState(failure.errorMessage)));
        },
        ifRight: (products){
          return emit(state.copyWith(productsApi: BaseSuccessState<List<ProductEntity>>(products)));
        }
    );
  }
  void loadSubCategories(String categoryId) async {
    emit(state.copyWith(subCategoriesApi: BaseLoadingState()));
    Either<Failure, List<SubCategoryEntity>> either = await subCategoryUseCase.execute(categoryId);
    either.fold(ifLeft: (failure){
      return emit(state.copyWith(subCategoriesApi: BaseErrorState(failure.errorMessage)));
    },
      ifRight: (subCategories){
    return emit(state.copyWith(subCategoriesApi: BaseSuccessState<List<SubCategoryEntity>>(subCategories)));
    });
  }

  void setSelectedCategory(CategoryEntity category) {
    emit(state.copyWith(selectedCategory: category));
    loadSubCategories(category.id!);
  }

  }


