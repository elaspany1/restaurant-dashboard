import 'dart:io';

import 'package:cofee_dashboard/core/services/database_services/supabase_database_service.dart';
import 'package:cofee_dashboard/core/services/storage_services/supabase_storage_services.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'editing_product_state.dart';

class EditingProductCubit extends Cubit<EditingProductState> {
  EditingProductCubit() : super(EditingProductInitial());
  SupabaseStorageServices storageServices = SupabaseStorageServices();
  final SupabaseDatabaseService _databaseService = SupabaseDatabaseService();
  Future<String> upDateData({
    required File? file,
    required ProductEntity productEntity,
    required String title,
    required String subtitle,
    required String image,
    required String category,
    required int id,
    required double price,
  }) async {
    emit(EditingProductLoading());
    if (file == null) {
      var result = await _databaseService.editData(
          tableName: 'products',
          title: title,
          subTitle: subtitle,
          price: price,
          category: category,
          id: id);
      result.fold((err) {
        emit(EditingProductFailed(message: err));
      }, (s) {
        emit(EditingProductSuccess(message: s));
      });
      return 'success';
    }

    var result = await storageServices.updateloadImage(
        bucketName: 'product-images',
        file: file,
        oldImage: productEntity.image);
    result.fold((er) {
      emit(EditingProductFailed(message: er));
    }, (url) async {
      emit(EditingProductLoading());
      var result = await _databaseService.editData(
          tableName: 'products',
          title: title,
          subTitle: subtitle,
          price: price,
          image: url,
          category: category,
          id: id);
      result.fold((err) {
        emit(EditingProductFailed(message: err));
      }, (s) {
        emit(EditingProductSuccess(message: s));
      });
      return url;
    });
    return '';
  }
}
