import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/dio_utils.dart';
import 'package:ecommerce_app/features/main_layout/data/models/category_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/category_response.dart';
import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/product_response.dart';
import 'package:ecommerce_app/features/main_layout/data/models/sub_category_dm.dart';
import 'package:ecommerce_app/features/main_layout/data/models/sub_category_response.dart';
import 'package:ecommerce_app/features/main_layout/data/repository/home_repository/data_source/home_remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl extends HomeRemoteDataSource{
   final String categoryPath = "/api/v1/categories";
   final String productPath = "/api/v1/products";
  DioUtils dioUtils;
  HomeRemoteDataSourceImpl(this.dioUtils);

  @override
  Future<Either<Failure, List<CategoryDM>>> loadCategories() async{
    try{
      Dio dio = dioUtils.getInstance();
      Response serverResponse = await dio.get(categoryPath);
      CategoryResponse categoryResponse =  CategoryResponse.fromJson(serverResponse.data);
      if(serverResponse.statusCode! >=200 && serverResponse.statusCode! < 300 ){
        return Right(categoryResponse.data!);
      }else{
        return Left(Failure(AppConstants.defaultErrorMessage));
      }
    }catch(e){
      return Left(Failure(e.toString()));

    }
  }

  @override
  Future<Either<Failure, List<ProductDM>>> loadProduct([String? category]) async{
    try{
      Dio dio = dioUtils.getInstance();
      Map<String , String>? queryParameters = category != null ?
          {"category[in]" : category}
          : null;

      Response serverResponse = await dio.get(productPath,queryParameters: queryParameters);
      ProductResponse productResponse = ProductResponse.fromJson(serverResponse.data);
      if(serverResponse.statusCode! >=200 && serverResponse.statusCode! <300 ){
        return Right(productResponse.data!);
      }else{
        return Left(Failure(AppConstants.defaultErrorMessage));
      }
    }catch(e){
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SubCategoryDM>>> loadSubCategories(String categoryId) async{
    try{
     Dio dio = dioUtils.getInstance();
     Response serverResponse = await dio.get("/api/v1/categories/$categoryId/subcategories");
    SubCategoryResponse subCategoryResponse = SubCategoryResponse.fromJson(serverResponse.data);
    if(serverResponse.statusCode! >= 200 && serverResponse.statusCode! < 300){
      return Right(subCategoryResponse.data!);
    }else{
      return Left(Failure(AppConstants.defaultErrorMessage));
    }
    }catch(e){
     return Left(Failure(e.toString()));
    }
  }

}