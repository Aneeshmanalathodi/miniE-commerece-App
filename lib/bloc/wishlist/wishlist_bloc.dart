import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniecommerceapp/model/product_model.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistLoaded([])) {
    on<AddToWishlist>(_onAddToWishlist);
    on<RemoveFromWishlist>(_onRemoveFromWishlist);
    on<ToggleWishlist>(_onToggleWishlist);
    on<ClearWishlist>(_onClearWishlist);
  }

  void _onAddToWishlist(
    AddToWishlist event,
    Emitter<WishlistState> emit,
  ) {
    if (state is! WishlistLoaded) return;

    final currentState = state as WishlistLoaded;
    final wishlistItems = List<Product>.from(currentState.wishlistItems);

    if (!wishlistItems.any((product) => product.id == event.product.id)) {
      wishlistItems.add(event.product);
      emit(WishlistLoaded(wishlistItems));
    }
  }

  void _onRemoveFromWishlist(
    RemoveFromWishlist event,
    Emitter<WishlistState> emit,
  ) {
    if (state is! WishlistLoaded) return;

    final currentState = state as WishlistLoaded;
    final wishlistItems = currentState.wishlistItems
        .where((product) => product.id != event.productId)
        .toList();

    emit(WishlistLoaded(wishlistItems));
  }

  void _onToggleWishlist(
    ToggleWishlist event,
    Emitter<WishlistState> emit,
  ) {
    if (state is! WishlistLoaded) return;

    final currentState = state as WishlistLoaded;
    
    if (currentState.isInWishlist(event.product.id)) {
      add(RemoveFromWishlist(event.product.id));
    } else {
      add(AddToWishlist(event.product));
    }
  }

  void _onClearWishlist(
    ClearWishlist event,
    Emitter<WishlistState> emit,
  ) {
    emit(WishlistLoaded([]));
  }
}