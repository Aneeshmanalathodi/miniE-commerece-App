import 'package:equatable/equatable.dart';
import 'package:miniecommerceapp/model/cart_item_model.dart';
abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> cartItems;

  const CartLoaded(this.cartItems);

  double get totalPrice {
    return cartItems.fold(0, (total, item) => total + item.totalPrice);
  }

  bool isInCart(int productId) {
    return cartItems.any((item) => item.product.id == productId);
  }

  int getItemQuantity(int productId) {
    final item = cartItems.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => throw Exception('Product not in cart'),
    );
    return item.quantity;
  }

  @override
  List<Object> get props => [cartItems];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object> get props => [message];
}