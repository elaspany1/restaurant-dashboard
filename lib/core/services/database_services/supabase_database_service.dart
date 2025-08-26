import 'package:cofee_dashboard/core/models/product_model.dart';
import 'package:cofee_dashboard/core/services/database_services/database_services.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseDatabaseService implements DatabaseServices {
  final supabase = Supabase.instance.client;
  static late List<ProductEntity> products;
  @override
  Future<Either<String, String>> addData(
      {required String tableName, required Map<String, dynamic> data}) async {
    try {
      await supabase.from('products').insert(data);
      return right('success');
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, List<ProductEntity>>> getAllProducts() async {
    try {
      var result = await supabase.from('products').select();

      products = result
          .map((e) => ProductModel.fromJson(e).productEntityFromModel())
          .toList();
      for (var element in products) {
        final imagePath = element.image;
        final imageUrl = supabase.storage
            .from('product-images')
            .getPublicUrl('images/$imagePath');
        element.image = imageUrl;
      }

      return right(products);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, dynamic>> deleteProduct(
      {required int id, required String image}) async {
    String name;
    try {
      final uri = Uri.parse(image);
      final segments = uri.pathSegments;

      // بنبدأ من index 3: [storage, v1, object, public, product-images, images, filename.jpg]
      // index 4 => اسم الباكت: product-images
      // index 5 => images/
      // index 6 => اسم الصورة

      if (segments.length >= 6) {
        final folder = segments[segments.length - 2]; // images
        final filename = segments.last; // scaled_IMG_20250725_165414.jpg
        name = '$folder/$filename'; // => images/scaled_IMG_20250725_165414.jpg
      } else {
        throw Exception('Invalid image URL');
      }
      await supabase.storage.from('product-images').remove([name]);
      var result = await supabase.from('products').delete().eq('id', id);

      return right(result);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, String>> editData(
      {required String tableName,
      required String title,
      required String subTitle,
      required double price,
      String? image,
      required String category,
      required int id}) async {
    try {
      if (image != null) {
        await supabase.from(tableName).update({
          'title': title,
          'sub_title': subTitle,
          'price': price,
          'image': image,
          'category': category
        }).eq('id', id);
        return right('تم التعديل ');
      }
      await supabase.from(tableName).update({
        'title': title,
        'sub_title': subTitle,
        'price': price,
        'category': category
      }).eq('id', id);
      return right('تم التعديل');
    } catch (e) {
      return left(e.toString());
    }
  }
}
