import 'package:ai38re/bloc/product/product_event.dart';
import 'package:ai38re/bloc/product/product_state.dart';
import 'package:ai38re/repo/product_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepo _productRepo;

  ProductBloc({required ProductRepo productRepo})
      : _productRepo = productRepo,
        super(const ProductState()) {
    on<AddProduct>(_onAddProduct);
    on<DeleteProduct>(_onDeleteProduct);
    on<UpdateProduct>(_onUpdateProduct);
    on<GetProductById>(_onGetProductById);
    on<GetAllProducts>(_onGetAllProducts);
    on<GetProductByCategory>(_onGetProductByCategory);
    on<SearchProduct>(_onSearchProduct);
    on<FilterProduct>(_onFilterProduct);
  }

  Future<void> _onAddProduct(
    AddProduct event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(actionStatus: ProductActionStatus.loading, error: null));
    try {
      await _productRepo.addProduct(event.model);
      final products = await _productRepo.getAllProduct();
      emit(state.copyWith(
        actionStatus: ProductActionStatus.success,
        status: ProductStatus.success,
        allProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(
        actionStatus: ProductActionStatus.failure,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onDeleteProduct(
    DeleteProduct event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(actionStatus: ProductActionStatus.loading, error: null));
    try {
      await _productRepo.deleteproduct(event.id);
      final products = await _productRepo.getAllProduct();
      emit(state.copyWith(
        actionStatus: ProductActionStatus.success,
        status: ProductStatus.success,
        allProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(
        actionStatus: ProductActionStatus.failure,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateProduct(
    UpdateProduct event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(actionStatus: ProductActionStatus.loading, error: null));
    try {
      await _productRepo.updateProduct(event.model);
      final products = await _productRepo.getAllProduct();
      emit(state.copyWith(
        actionStatus: ProductActionStatus.success,
        status: ProductStatus.success,
        allProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(
        actionStatus: ProductActionStatus.failure,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onGetProductById(
    GetProductById event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, error: null));
    try {
      final product = await _productRepo.getProductById(event.id);
      emit(state.copyWith(status: ProductStatus.success, product: product));
    } on Exception catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onGetAllProducts(
    GetAllProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, error: null));
    try {
      final products = await _productRepo.getAllProduct();
      emit(state.copyWith(status: ProductStatus.success, allProducts: products));
    } on Exception catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onGetProductByCategory(
    GetProductByCategory event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, error: null));
    try {
      final products = await _productRepo.getProductByCategory(event.categoryId);
      emit(state.copyWith(
        status: ProductStatus.success,
        categoryProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onSearchProduct(
    SearchProduct event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, error: null));
    try {
      final products = await _productRepo.searchProduct(event.name);
      emit(state.copyWith(
        status: ProductStatus.success,
        searchProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    }
  }

  Future<void> _onFilterProduct(
    FilterProduct event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, error: null));
    try {
      final products = await _productRepo.filterProduct(event.price);
      emit(state.copyWith(
        status: ProductStatus.success,
        filterProducts: products,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(status: ProductStatus.failure, error: e.toString()));
    }
  }
}
