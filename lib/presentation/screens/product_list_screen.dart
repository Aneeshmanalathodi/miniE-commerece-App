import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniecommerceapp/bloc/cart/cart_bloc.dart';
import 'package:miniecommerceapp/bloc/cart/cart_state.dart';
import 'package:miniecommerceapp/bloc/product/product_bloc.dart';
import 'package:miniecommerceapp/bloc/product/product_event.dart';
import 'package:miniecommerceapp/bloc/product/product_state.dart';
import 'package:miniecommerceapp/bloc/wishlist/wishlist_bloc.dart';
import 'package:miniecommerceapp/bloc/wishlist/wishlist_state.dart';
import '../widgets/product_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/custom_error_widget.dart';
import '../widgets/empty_widget.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    BlocProvider.of<ProductBloc>(context).add(FetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          BlocBuilder<WishlistBloc, WishlistState>(
            builder: (context, state) {
              final wishlistCount = state is WishlistLoaded
                  ? state.wishlistItems.length
                  : 0;

              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WishlistScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.favorite_border),
                  ),
                  if (wishlistCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          wishlistCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final cartCount = state is CartLoaded
                  ? state.cartItems.length
                  : 0;

              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          cartCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    BlocProvider.of<ProductBloc>(
                      context,
                    ).add(const SearchProducts(''));
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              onChanged: (value) {
                BlocProvider.of<ProductBloc>(
                  context,
                ).add(SearchProducts(value));
              },
            ),
          ),

          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return const LoadingWidget();
                } else if (state is ProductError) {
                  return CustomErrorWidget(
                    message: state.message,
                    onRetry: () {
                      BlocProvider.of<ProductBloc>(
                        context,
                      ).add(FetchProducts());
                    },
                  );
                } else if (state is ProductLoaded) {
                  if (state.products.isEmpty) {
                    return EmptyWidget(
                      message: state.searchQuery?.isNotEmpty == true
                          ? 'No products found for "${state.searchQuery}"'
                          : 'No products available',
                      icon: state.searchQuery?.isNotEmpty == true
                          ? Icons.search_off
                          : Icons.inventory_2_outlined,
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      BlocProvider.of<ProductBloc>(
                        context,
                      ).add(FetchProducts());
                    },
                    child: ListView.builder(
                      itemCount: state.products.length,
                      itemBuilder: (context, index) {
                        final product = state.products[index];
                        return ProductCard(product: product);
                      },
                    ),
                  );
                }
                return const LoadingWidget();
              },
            ),
          ),
        ],
      ),
    );
  }
}
