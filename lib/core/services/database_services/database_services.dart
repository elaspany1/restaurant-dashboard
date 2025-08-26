import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:dartz/dartz.dart';

abstract class DatabaseServices {
  Future<Either<String, String>> addData(
      {required String tableName, required Map<String, dynamic> data});
  Future<Either<String, List<ProductEntity>>> getAllProducts();
  Future<Either<String, dynamic>> deleteProduct(
      {required int id, required String image});
  Future<Either<String, String>> editData(
      {required String tableName,
      required String title,
      required String subTitle,
      required double price,
      required String image,
      required String category,
      required int id});
}
