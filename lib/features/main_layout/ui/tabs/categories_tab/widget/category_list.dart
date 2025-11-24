import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/widget/category_item.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({super.key});
  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
        return Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                    width: 1,
                    color: AppColors.categoryContainer),
                bottom: BorderSide(
                    width: 1,
                    color: AppColors.categoryContainer),
                left: BorderSide(
                    width: 1,
                    color: AppColors.categoryContainer),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
            ),
            child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
                child: buildCategoriesList()
            ),
          ),
        );
  }
  Widget buildCategoriesList(){
    return BlocBuilder<HomeCubit,HomeCubitState>(
      builder: (context,state){
        if(state.categoriesApi is BaseSuccessState){
          List<CategoryEntity> categories = (state.categoriesApi as BaseSuccessState<List<CategoryEntity>>).data;
          return ClipRRect(
            // clip the corners of the container that hold the list view
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              bottomLeft: Radius.circular(15),
            ),
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) => CategoryItem(
                index,
                categories[index],
                selectedIndex == index,
                onItemIndex,
              ),
            ),
          );
        }else if(state.categoriesApi is BaseErrorState){
          String errorMessage = (state.categoriesApi as BaseErrorState).errorMessage;
          return ErrorWidget(errorMessage);
        }else{
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
  onItemIndex(CategoryEntity category, int index) {
    BlocProvider.of<HomeCubit>(context).setSelectedCategory(category);
    setState(() {
      selectedIndex = index;
    });
  }
}
