import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniecommerceapp/model/cart_item_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartLoaded([])) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<IncreaseQuantity>(_onIncreaseQuantity);
    on<DecreaseQuantity>(_onDecreaseQuantity);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final cartItems = List<CartItem>.from(currentState.cartItems);
    final index = cartItems.indexWhere((item) => item.product.id == event.product.id);

    if (index != -1) {
      // Update quantity
      cartItems[index] = cartItems[index].copyWith(
        quantity: cartItems[index].quantity + 1,
      );
    } else {
      // Add new item
      cartItems.add(CartItem(product: event.product, quantity: 1));
    }

    emit(CartLoaded(cartItems));
  }

  void _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final cartItems = currentState.cartItems
        .where((item) => item.product.id != event.productId)
        .toList();

    emit(CartLoaded(cartItems));
  }

  void _onIncreaseQuantity(
    IncreaseQuantity event,
    Emitter<CartState> emit,
  ) {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final cartItems = List<CartItem>.from(currentState.cartItems);
    final index = cartItems.indexWhere((item) => item.product.id == event.productId);

    if (index != -1) {
      cartItems[index] = cartItems[index].copyWith(
        quantity: cartItems[index].quantity + 1,
      );
      emit(CartLoaded(cartItems));
    }
  }

  void _onDecreaseQuantity(
    DecreaseQuantity event,
    Emitter<CartState> emit,
  ) {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final cartItems = List<CartItem>.from(currentState.cartItems);
    final index = cartItems.indexWhere((item) => item.product.id == event.productId);

    if (index != -1) {
      if (cartItems[index].quantity > 1) {
        cartItems[index] = cartItems[index].copyWith(
          quantity: cartItems[index].quantity - 1,
        );
        emit(CartLoaded(cartItems));
      } else {
        // Remove item if quantity becomes 0
        _onRemoveFromCart(RemoveFromCart(event.productId), emit);
      }
    }
  }

  void _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<CartState> emit,
  ) {
    if (state is! CartLoaded) return;

    final currentState = state as CartLoaded;
    final cartItems = List<CartItem>.from(currentState.cartItems);
    final index = cartItems.indexWhere((item) => item.product.id == event.productId);

    if (index != -1) {
      if (event.quantity > 0) {
        cartItems[index] = cartItems[index].copyWith(
          quantity: event.quantity,
        );
        emit(CartLoaded(cartItems));
      } else {
        _onRemoveFromCart(RemoveFromCart(event.productId), emit);
      }
    }
  }

  void _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) {
    emit(CartLoaded([]));
  }
}