part of 'products_cubit.dart';

abstract class ProductsState {}

class GetProductsInitial extends ProductsState {}

class GetProductsSuccess extends ProductsState {
  final List<ProductEntity> productsList;

  GetProductsSuccess({required this.productsList});
}

class GetProductsFailed extends ProductsState {
  final String message;

  GetProductsFailed({required this.message});
}

class GetProductsLoading extends ProductsState {}

class GetImageState extends ProductsState {}

class ProductsSelectCategory extends ProductsState {}
