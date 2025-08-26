import 'package:cofee_dashboard/core/services/database_services/supabase_database_service.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  List<ProductEntity> allProducts = [];
  SupabaseDatabaseService supabaseDatabaseService = SupabaseDatabaseService();
  int? categoriesIndex;
  ProductsCubit() : super(GetProductsInitial());

  Future<List<ProductEntity>> getAllProducts() async {
    emit(GetProductsLoading());
    var result = await supabaseDatabaseService.getAllProducts();
    result.fold((e) {
      emit(GetProductsFailed(message: e));
    }, (products) {
      allProducts = products;
      emit(GetProductsSuccess(productsList: allProducts));
    });
    return allProducts;
  }

  deleteProduct({required int id, required String image}) async {
    emit(GetProductsLoading());
    var result =
        await supabaseDatabaseService.deleteProduct(id: id, image: image);

    result.fold((e) {
      emit(GetProductsFailed(message: e));
    }, (d) {
      emit(ProductsSelectCategory());
    });
  }
}
