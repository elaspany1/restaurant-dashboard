part of 'editing_product_cubit.dart';

abstract class EditingProductState {}

class EditingProductInitial extends EditingProductState {}

class EditingProductLoading extends EditingProductState {}

class EditingProductSuccess extends EditingProductState {
  final String message;

  EditingProductSuccess({required this.message});
}

class EditingProductFailed extends EditingProductState {
  final String message;

  EditingProductFailed({required this.message});
}
