import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductByCategoryUsecase{
  HomeRepository homeRepository;
  GetProductByCategoryUsecase(this.homeRepository);
  Future<Either<Failure,List<ProductEntity>>> execute(String categoryId){
    return homeRepository.loadProducts(categoryId);
  }
}