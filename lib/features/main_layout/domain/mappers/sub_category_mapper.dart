import 'package:ecommerce_app/features/main_layout/data/models/sub_category_dm.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/sub_category_entity.dart';
import 'package:injectable/injectable.dart';
@injectable
class SubCategoryMapper{
  SubCategoryEntity toSubCategory(SubCategoryDM model){
    return SubCategoryEntity(
        name: model.name,
        id: model.id,
        imageUrl: model.category);
  }
  List<SubCategoryEntity> toSubCategories(List<SubCategoryDM> subCategoriesDM){
    return subCategoriesDM.map((subCategory)=> toSubCategory(subCategory)).toList();
  }
}