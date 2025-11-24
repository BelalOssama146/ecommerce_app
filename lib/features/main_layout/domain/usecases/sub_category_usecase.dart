import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubCategoryUseCase{
  HomeRepository homeRepository;
  SubCategoryUseCase(this.homeRepository);
  Future<Either<Failure,List<SubCategoryEntity>>> execute(String categoryId)async{
    return homeRepository.loadSubCategories(categoryId);
  }
}