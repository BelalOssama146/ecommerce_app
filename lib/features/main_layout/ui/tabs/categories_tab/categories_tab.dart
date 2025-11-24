import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/widget/category_list.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/widget/sub_categories_list.dart';
import 'package:flutter/material.dart';

class CategoriesTabScreen extends StatefulWidget {
  const CategoriesTabScreen({super.key});

  @override
  State<CategoriesTabScreen> createState() => _CategoriesTabScreenState();
}

class _CategoriesTabScreenState extends State<CategoriesTabScreen> {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding:  EdgeInsets.symmetric(horizontal: 12,vertical: 12),
      child: Row(
        children: [
            CategoryList(),
            SizedBox(width: 24,),
            SubCategoriesList()
        ],
      ),
    );
  }
}
