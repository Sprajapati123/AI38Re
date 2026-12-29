import 'package:ai38re/model/product_model.dart';
import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class AddProduct extends ProductEvent {
  final ProductModel model;

  const AddProduct(this.model);

  @override
  List<Object?> get props => [model];
}

class DeleteProduct extends ProductEvent {
  final String id;

  const DeleteProduct(this.id);

  @override
  List<Object?> get props => [id];
}

class UpdateProduct extends ProductEvent {
  final ProductModel model;

  const UpdateProduct(this.model);

  @override
  List<Object?> get props => [model];
}

class GetProductById extends ProductEvent {
  final String id;

  const GetProductById(this.id);

  @override
  List<Object?> get props => [id];
}

class GetAllProducts extends ProductEvent {
  const GetAllProducts();
}

class GetProductByCategory extends ProductEvent {
  final String categoryId;

  const GetProductByCategory(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class SearchProduct extends ProductEvent {
  final String name;

  const SearchProduct(this.name);

  @override
  List<Object?> get props => [name];
}

class FilterProduct extends ProductEvent {
  final double price;

  const FilterProduct(this.price);

  @override
  List<Object?> get props => [price];
}
