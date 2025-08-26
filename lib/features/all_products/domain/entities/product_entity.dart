import 'package:cofee_dashboard/core/constants.dart';

class ProductEntity {
  final int id;
  final String title;
  final String subTitle;
  final num price;

  String image;
  final CategoryType categoryType;
  ProductEntity(
      {required this.id,
      required this.title,
      required this.image,
      required this.subTitle,
      required this.price,
      required this.categoryType});
}
