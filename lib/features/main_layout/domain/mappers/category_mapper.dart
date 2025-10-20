import 'package:ecommerce_app/features/main_layout/data/models/category_dm.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:injectable/injectable.dart';
@injectable
class CategoryMapper{
  CategoryEntity toCategory(CategoryDM model){
    return CategoryEntity(
        imageUrl: model.image, name: model.name, id: model.id);
  }
  List<CategoryEntity> toCategories(List<CategoryDM> categoriesDM){
    return categoriesDM.map((categoryDM) => toCategory(categoryDM)).toList();
  }
}