import 'package:equatable/equatable.dart';
import 'package:miniecommerceapp/model/product_model.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object> get props => [];
}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistLoaded extends WishlistState {
  final List<Product> wishlistItems;

  const WishlistLoaded(this.wishlistItems);

  bool isInWishlist(int productId) {
    return wishlistItems.any((product) => product.id == productId);
  }

  @override
  List<Object> get props => [wishlistItems];
}

class WishlistError extends WishlistState {
  final String message;

  const WishlistError(this.message);

  @override
  List<Object> get props => [message];
}
