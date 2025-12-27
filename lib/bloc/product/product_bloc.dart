import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniecommerceapp/model/product_model.dart';
import 'package:miniecommerceapp/services/api_services.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiService _apiService = ApiService();
  List<Product> _allProducts = [];

  ProductBloc() : super(ProductInitial()) {
    on<FetchProducts>(_onFetchProducts);
    on<SearchProducts>(_onSearchProducts);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onFetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    try {
      _allProducts = await _apiService.fetchProducts();
      emit(ProductLoaded(_allProducts));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> _onSearchProducts(
    SearchProducts event,
    Emitter<ProductState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(ProductLoaded(_allProducts));
      return;
    }

    emit(ProductLoading());
    try {
      final filteredProducts = await _apiService.searchProducts(event.query);
      emit(ProductLoaded(filteredProducts, searchQuery: event.query));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  void _onClearSearch(
    ClearSearch event,
    Emitter<ProductState> emit,
  ) {
    emit(ProductLoaded(_allProducts));
  }
}