part of 'add_product_cubit.dart';

abstract class AddProductState {}

class AddProductInitial extends AddProductState {}

class AddProductLoading extends AddProductState {}

class AddProductSuccess extends AddProductState {
  final String message;

  AddProductSuccess({required this.message});
}

class AddProductFailed extends AddProductState {
  final String message;

  AddProductFailed({required this.message});
}
