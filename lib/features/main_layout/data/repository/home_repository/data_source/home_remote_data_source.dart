import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/data/models/category_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';

abstract class HomeRemoteDataSource{
  Future<Either<Failure,List<CategoryDM>>> loadCategories();
  Future<Either<Failure,List<ProductDM>>> loadProduct();
}