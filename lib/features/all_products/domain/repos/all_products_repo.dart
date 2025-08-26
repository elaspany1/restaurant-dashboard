import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';

abstract class AllProductsRepo {
  List<ProductEntity> getAllProducts();
}
