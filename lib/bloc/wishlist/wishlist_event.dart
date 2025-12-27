import 'package:equatable/equatable.dart';
import 'package:miniecommerceapp/model/product_model.dart';

abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object> get props => [];
}

class AddToWishlist extends WishlistEvent {
  final Product product;

  const AddToWishlist(this.product);

  @override
  List<Object> get props => [product];
}

class RemoveFromWishlist extends WishlistEvent {
  final int productId;

  const RemoveFromWishlist(this.productId);

  @override
  List<Object> get props => [productId];
}

class ToggleWishlist extends WishlistEvent {
  final Product product;

  const ToggleWishlist(this.product);

  @override
  List<Object> get props => [product];
}

class ClearWishlist extends WishlistEvent {}