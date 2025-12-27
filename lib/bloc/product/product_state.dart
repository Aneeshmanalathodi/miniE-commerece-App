import 'package:equatable/equatable.dart';
import 'package:miniecommerceapp/model/product_model.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final String? searchQuery;

  const ProductLoaded(this.products, {this.searchQuery});

  @override
  List<Object> get props => [products, searchQuery ?? ''];
}

class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object> get props => [message];
}