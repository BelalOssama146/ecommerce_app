import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';

abstract class HomeRepository{
  Future<Either<Failure,List<CategoryEntity>>> loadCategories();
  Future<Either<Failure,List<ProductEntity>>> loadProducts([String? category]);
  Future<Either<Failure,List<SubCategoryEntity>>> loadSubCategories(String categoryId);

}