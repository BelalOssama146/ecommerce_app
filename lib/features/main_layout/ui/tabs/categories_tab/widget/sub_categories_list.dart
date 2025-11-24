import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/widget/category_card_item.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/widget/sub_categories_item.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubCategoriesList extends StatefulWidget {
  const SubCategoriesList({super.key});

  @override
  State<SubCategoriesList> createState() => _SubCategoriesListState();
}

class _SubCategoriesListState extends State<SubCategoriesList> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeCubitState>(
      builder: (context, state) {
        return Expanded(
          flex: 2,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Text(
                  state.selectedCategory?.name ?? "",
                  style: AppStyle.getRegularStyle,
                ),
              ),
              SliverToBoxAdapter(
                child: CategoryCardItem(
                  state.selectedCategory?.imageUrl ?? AppAssets.categoryCard,
                  state.selectedCategory?.name ?? "",
                  goToCategoryProductListScreen,
                ),
              ),
              buildSubCategoriesList(state.subCategoriesApi),
            ],
          ),
        );
      },
    );
  }

  Widget buildSubCategoriesList(BaseApiState subCategoriesApi) {
    if(subCategoriesApi is BaseSuccessState){
      List<SubCategoryEntity> successSubCategories = subCategoriesApi.data;
      if(successSubCategories.isEmpty ){
      return SliverToBoxAdapter(child: Center(child: Text("No Sub Category found")),);
      }else{
        return SliverGrid(
          delegate: SliverChildBuilderDelegate(
                (context, index) =>
                SubCategoriesItem(
                    AppAssets.suits,
                    successSubCategories[index].name??"",
                        goToCategoryProductListScreen),
            childCount: successSubCategories.length,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1/1.5,
          ),
        );

      }
    }else if(subCategoriesApi is BaseErrorState){
      String errorMessage = (subCategoriesApi).errorMessage;
      return SliverToBoxAdapter(child: ErrorWidget(errorMessage));
    }else{
      return SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
    }
  }

   goToCategoryProductListScreen() {
    Navigator.pushNamed(context, Routes.productsScreen,
        arguments:BlocProvider.of<HomeCubit>(context).state.selectedCategory!.id);
   }
}
