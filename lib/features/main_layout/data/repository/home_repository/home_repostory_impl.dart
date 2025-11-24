import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/data/models/category_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/sub_category_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/repository/home_repository/data_source/home_remote_data_source.dart';
import 'package:ecommerce_app/features/main_layout/domain/mappers/category_mapper.dart';
import 'package:ecommerce_app/features/main_layout/domain/mappers/product_mapper.dart';
import 'package:ecommerce_app/features/main_layout/domain/mappers/sub_category_mapper.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:dart_either/dart_either.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl extends HomeRepository {
  HomeRemoteDataSource homeRemoteDataSource;
  InternetConnectionChecker internetConnectionChecker;
  ProductMapper productMapper;
  CategoryMapper categoryMapper;
  SubCategoryMapper subCategoryMapper;
  HomeRepositoryImpl(
    this.homeRemoteDataSource,
    this.internetConnectionChecker,
    this.productMapper,
    this.categoryMapper,
    this.subCategoryMapper
  );

  @override
  Future<Either<Failure, List<CategoryEntity>>> loadCategories() async {
    try {
      final isConnected = await internetConnectionChecker.hasConnection;
      if (!isConnected) {
        return Left(Failure(AppConstants.internetErrorMessage));
      }
      Either<Failure,List<CategoryDM>> either = await homeRemoteDataSource.loadCategories();
      return either.fold(
        ifLeft: (failure) {
          return Left(failure);
        },
        ifRight: (categoriesDM) {
          return Right(categoryMapper.toCategories(categoriesDM));
        },
      );
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> loadProducts([String? category]) async {
    try {
      final isConnected = await internetConnectionChecker.hasConnection;
      if (!isConnected) {
        return Left(Failure(AppConstants.internetErrorMessage));
      }
      Either<Failure,List<ProductDM>> either = await homeRemoteDataSource.loadProduct(category);
      return either.fold(
        ifLeft: (failure) {
          return Left(failure);
        },
        ifRight: (productsDm) {
          return Right(productMapper.toProducts(productsDm));
        },
      );
    } catch (e) {
      return Left(Failure(e.toString()));}}
  @override
  Future<Either<Failure, List<SubCategoryEntity>>> loadSubCategories(String categoryId) async{
    try{
      final isConnected = await internetConnectionChecker.hasConnection;
      if(!isConnected){
        return Left(Failure(AppConstants.internetErrorMessage));
      }
      Either<Failure, List<SubCategoryDM>> either = await homeRemoteDataSource.loadSubCategories(categoryId);
      return either.fold(
          ifLeft:(failure){
            return Left(failure);
          },
          ifRight:(subCategoriesDM){
            return Right(subCategoryMapper.toSubCategories(subCategoriesDM));
          });
    }catch(e){
      return Left(Failure(e.toString()));
    }
  }
}
