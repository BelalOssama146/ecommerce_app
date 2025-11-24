import 'package:ecommerce_app/features/main_layout/data/models/sub_category_dm.dart';
class ProductDM {
  ProductDM({
    this.sold,
    this.images,
    this.subcategory,
    this.ratingsQuantity,
    this.id,
    this.title,
    this.slug,
    this.description,
    this.quantity,
    this.price,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductDM.fromJson(Map<String, dynamic> json) {
    return ProductDM(
      sold: (json['sold'] as num?)?.toInt() ?? 0,
      images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      subcategory: (json['subcategory'] as List?)
          ?.map((v) => SubCategoryDM.fromJson(v))
          .toList() ??
          [],
      ratingsQuantity: (json['ratingsQuantity'] as num?)?.toInt() ?? 0,
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageCover: json['imageCover']?.toString() ?? '',
      category: json['category'] is Map<String, dynamic>
          ? ProductDM.fromJson(json['category'])
          : null,
      brand: json['brand'] is Map<String, dynamic>
          ? ProductDM.fromJson(json['brand'])
          : null,
      ratingsAverage: (json['ratingsAverage'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
    );
  }

  int? sold;
  List<String>? images;
  List<SubCategoryDM>? subcategory;
  int? ratingsQuantity;
  String? id;
  String? title;
  String? slug;
  String? description;
  int? quantity;
  double? price;
  String? imageCover;
  ProductDM? category;
  ProductDM? brand;
  double? ratingsAverage;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sold'] = sold;
    map['images'] = images;
    map['subcategory'] = subcategory?.map((v) => v.toJson()).toList();
    map['ratingsQuantity'] = ratingsQuantity;
    map['_id'] = id;
    map['title'] = title;
    map['slug'] = slug;
    map['description'] = description;
    map['quantity'] = quantity;
    map['price'] = price;
    map['imageCover'] = imageCover;
    map['category'] = category?.toJson();
    map['brand'] = brand?.toJson();
    map['ratingsAverage'] = ratingsAverage;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    return map;
  }
}





// class ProductDM {
//   ProductDM({
//     this.sold,
//     this.images,
//     this.subcategory,
//     this.ratingsQuantity,
//     this.id,
//     this.title,
//     this.slug,
//     this.description,
//     this.quantity,
//     this.price,
//     this.imageCover,
//     this.category,
//     this.brand,
//     this.ratingsAverage,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   ProductDM.fromJson(dynamic json) {
//     sold = json['sold'];
//     images = json['images'] != null ? json['images'].cast<String>() : [];
//     if (json['subcategory'] != null) {
//       subcategory = [];
//       json['subcategory'].forEach((v) {
//         subcategory?.add(Subcategory.fromJson(v));
//       });
//     }
//     ratingsQuantity = json['ratingsQuantity'];
//     title = json['title'];
//     slug = json['slug'];
//     description = json['description'];
//     quantity = json['quantity'];
//     price = json['price'];
//     imageCover = json['imageCover'];
//     category = json['category'] != null ? ProductDM.fromJson(json['category']) : null;
//     brand = json['brand'] != null ? ProductDM.fromJson(json['brand']) : null;
//     ratingsAverage = json['ratingsAverage'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     id = json['id'];
//   }
//   int? sold;
//   List<String>? images;
//   List<Subcategory>? subcategory;
//   int? ratingsQuantity;
//   String? id;
//   String? title;
//   String? slug;
//   String? description;
//   int? quantity;
//   String? price;
//   String? imageCover;
//   ProductDM? category;
//   ProductDM? brand;
//   String? ratingsAverage;
//   String? createdAt;
//   String? updatedAt;
//
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['sold'] = sold;
//     map['images'] = images;
//     if (subcategory != null) {
//       map['subcategory'] = subcategory?.map((v) => v.toJson()).toList();
//     }
//     map['ratingsQuantity'] = ratingsQuantity;
//     map['_id'] = id;
//     map['title'] = title;
//     map['slug'] = slug;
//     map['description'] = description;
//     map['quantity'] = quantity;
//     map['price'] = price;
//     map['imageCover'] = imageCover;
//     if (category != null) {
//       map['category'] = category?.toJson();
//     }
//     if (brand != null) {
//       map['brand'] = brand?.toJson();
//     }
//     map['ratingsAverage'] = ratingsAverage;
//     map['createdAt'] = createdAt;
//     map['updatedAt'] = updatedAt;
//     map['id'] = id;
//     return map;
//   }
//
// }
