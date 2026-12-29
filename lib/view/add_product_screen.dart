import 'dart:io';

import 'package:ai38re/bloc/image/image_bloc.dart';
import 'package:ai38re/bloc/image/image_event.dart';
import 'package:ai38re/bloc/image/image_state.dart';
import 'package:ai38re/bloc/product/product_bloc.dart';
import 'package:ai38re/bloc/product/product_event.dart';
import 'package:ai38re/bloc/product/product_state.dart';
import 'package:ai38re/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

class ManageProductScreen extends StatefulWidget {
  final id;

  const ManageProductScreen({super.key, this.id});

  @override
  State<ManageProductScreen> createState() => _ManageProductScreenState();
}

class _ManageProductScreenState extends State<ManageProductScreen> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descController = TextEditingController();

  final picker = ImagePicker();
  File? _pickedImage;
  bool _populated = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.id != null) {
        context.read<ProductBloc>().add(GetProductById(widget.id));
      } else {
        context.read<ImageBloc>().add(const SetImageUrl(null));
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() {
      _pickedImage = File(picked.path);
    });

    if (!mounted) return;
    context.read<ImageBloc>().add(UploadImage(picked.path));
  }

  Widget _buildImagePreview(ImageState imageState) {
    if (imageState.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_pickedImage != null) {
      return Image.file(_pickedImage!, fit: BoxFit.cover);
    }
    if (imageState.imageUrl != null && imageState.imageUrl!.isNotEmpty) {
      return Image.network(imageState.imageUrl!, fit: BoxFit.cover);
    }
    return const Icon(Icons.add_a_photo, size: 40);
  }

  void _onSubmit(BuildContext context, ImageState imageState) {
    if (imageState.loading) {
      Fluttertoast.showToast(msg: "Please wait, image is uploading");
      return;
    }
    final model = ProductModel(
      id: widget.id ?? "",
      name: nameController.text,
      price: double.parse(priceController.text),
      description: descController.text,
      imageUrl: imageState.imageUrl,
    );
    if (widget.id == null) {
      context.read<ProductBloc>().add(AddProduct(model));
    } else {
      context.read<ProductBloc>().add(UpdateProduct(model));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProductBloc, ProductState>(
      listener: (context, state) {
        // Populate the form fields once the product to edit has loaded.
        if (widget.id != null && state.product != null && !_populated) {
          _populated = true;
          nameController.text = "${state.product?.name}";
          priceController.text = "${state.product?.price}";
          descController.text = "${state.product?.description}";
          context.read<ImageBloc>().add(SetImageUrl(state.product?.imageUrl));
        }

        // React to add/update results.
        if (state.actionStatus == ProductActionStatus.success) {
          Navigator.pop(context);
        } else if (state.actionStatus == ProductActionStatus.failure) {
          Fluttertoast.showToast(msg: state.error.toString());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.id == null ? "Add Product" : "Update Product"),
        ),
        body: BlocBuilder<ImageBloc, ImageState>(
          builder: (context, imageState) {
            return Column(
              children: [
                GestureDetector(
                  onTap: imageState.loading ? null : _pickImage,
                  child: Container(
                    height: 150,
                    width: 150,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: _buildImagePreview(imageState),
                  ),
                ),
                TextFormField(controller: nameController),
                TextFormField(controller: priceController),
                TextFormField(controller: descController),

                ElevatedButton(
                  onPressed: () => _onSubmit(context, imageState),
                  child: BlocBuilder<ProductBloc, ProductState>(
                    builder: (context, state) {
                      return state.loading
                          ? const CircularProgressIndicator()
                          : Text(
                              widget.id == null
                                  ? "Add Product"
                                  : "Update Product",
                            );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
