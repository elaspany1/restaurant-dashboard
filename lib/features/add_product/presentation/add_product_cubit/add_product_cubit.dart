import 'dart:io';

import 'package:cofee_dashboard/core/services/database_services/supabase_database_service.dart';
import 'package:cofee_dashboard/core/services/storage_services/supabase_storage_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit() : super(AddProductInitial());
  SupabaseStorageServices storageServices = SupabaseStorageServices();
  final SupabaseDatabaseService _databaseService = SupabaseDatabaseService();
  Future<String> uploadData(
      {required File file, required Map<String, dynamic> data}) async {
    emit(AddProductLoading());
    var result = await storageServices.uploadImage(
        bucketName: 'product-images', file: file);
    result.fold((er) {
      emit(AddProductFailed(message: er));
    }, (url) async {
      var result =
          await _databaseService.addData(tableName: 'products', data: data);
      result.fold((err) {
        emit(AddProductFailed(message: err));
      }, (s) {
        emit(AddProductSuccess(message: s));
      });
      return url;
    });
    return '';
  }
}
