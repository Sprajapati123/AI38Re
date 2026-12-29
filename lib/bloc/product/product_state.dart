import 'package:ai38re/model/product_model.dart';
import 'package:equatable/equatable.dart';

/// Status of read operations (loading lists / single product).
enum ProductStatus { initial, loading, success, failure }

/// Status of mutation operations (add / update / delete).
enum ProductActionStatus { none, loading, success, failure }

class ProductState extends Equatable {
  final ProductStatus status;
  final ProductActionStatus actionStatus;
  final ProductModel? product;
  final List<ProductModel>? allProducts;
  final List<ProductModel>? categoryProducts;
  final List<ProductModel>? filterProducts;
  final List<ProductModel>? searchProducts;
  final String? error;

  const ProductState({
    this.status = ProductStatus.initial,
    this.actionStatus = ProductActionStatus.none,
    this.product,
    this.allProducts,
    this.categoryProducts,
    this.filterProducts,
    this.searchProducts,
    this.error,
  });

  bool get loading =>
      status == ProductStatus.loading ||
      actionStatus == ProductActionStatus.loading;

  ProductState copyWith({
    ProductStatus? status,
    ProductActionStatus? actionStatus,
    ProductModel? product,
    List<ProductModel>? allProducts,
    List<ProductModel>? categoryProducts,
    List<ProductModel>? filterProducts,
    List<ProductModel>? searchProducts,
    String? error,
  }) {
    return ProductState(
      status: status ?? this.status,
      actionStatus: actionStatus ?? this.actionStatus,
      product: product ?? this.product,
      allProducts: allProducts ?? this.allProducts,
      categoryProducts: categoryProducts ?? this.categoryProducts,
      filterProducts: filterProducts ?? this.filterProducts,
      searchProducts: searchProducts ?? this.searchProducts,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        status,
        actionStatus,
        product,
        allProducts,
        categoryProducts,
        filterProducts,
        searchProducts,
        error,
      ];
}
