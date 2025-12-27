import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniecommerceapp/bloc/wishlist/wishlist_bloc.dart';
import 'package:miniecommerceapp/bloc/wishlist/wishlist_event.dart';
import 'package:miniecommerceapp/bloc/wishlist/wishlist_state.dart';
import '../widgets/wishlist_item_card.dart';
import '../widgets/empty_widget.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        actions: [
          BlocBuilder<WishlistBloc, WishlistState>(
            builder: (context, state) {
              if (state is! WishlistLoaded || state.wishlistItems.isEmpty) {
                return const SizedBox();
              }
              
              return IconButton(
                onPressed: () {
                  _showClearWishlistDialog(context);
                },
                icon: const Icon(Icons.delete_sweep),
                tooltip: 'Clear Wishlist',
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<WishlistBloc, WishlistState>(
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WishlistLoaded) {
            if (state.wishlistItems.isEmpty) {
              return const EmptyWidget(
                message: 'Your wishlist is empty',
                icon: Icons.favorite_border,
              );
            }
            
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.wishlistItems.length,
              itemBuilder: (context, index) {
                final product = state.wishlistItems[index];
                return WishlistItemCard(product: product);
              },
            );
          } else if (state is WishlistError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  void _showClearWishlistDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Wishlist'),
        content: const Text('Are you sure you want to clear all items from your wishlist?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<WishlistBloc>().add(ClearWishlist());
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Wishlist cleared successfully'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}