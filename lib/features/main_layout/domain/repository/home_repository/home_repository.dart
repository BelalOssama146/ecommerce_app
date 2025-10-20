import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';

abstract class HomeRepository{
  Future<Either<Failure,List<CategoryEntity>>> loadCategories();
  Future<Either<Failure,List<ProductEntity>>> loadProducts();
}