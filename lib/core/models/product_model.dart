import 'package:cofee_dashboard/core/constants.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';

class ProductModel {
  final int id;
  final String title;
  final String subTitle;
  final num price;
  final CategoryType categoryType;
  final String image;
  ProductModel(
      {required this.id,
      required this.title,
      required this.image,
      required this.subTitle,
      required this.price,
      required this.categoryType});
  factory ProductModel.fromJson(Map<String, dynamic> data) {
    return ProductModel(
        id: data['id'],
        title: data['title'],
        image: data['image'],
        subTitle: data['sub_title'],
        price: data['price'],
        categoryType: data['category']);
  }
  ProductEntity productEntityFromModel() {
    return ProductEntity(
        id: id,
        title: title,
        image: image,
        subTitle: subTitle,
        price: price,
        categoryType: categoryType);
  }
}
