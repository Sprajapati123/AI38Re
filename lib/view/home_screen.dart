import 'package:ai38re/bloc/product/product_bloc.dart';
import 'package:ai38re/bloc/product/product_event.dart';
import 'package:ai38re/bloc/product/product_state.dart';
import 'package:ai38re/view/add_product_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductBloc>().add(const GetAllProducts());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ManageProductScreen()),
          );
        },
        icon: Icon(Icons.add),
        label: Text("Add Products"),
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.allProducts == null) {
            return const Center(child: Text("No products"));
          }
          return ListView.builder(
            itemCount: state.allProducts!.length,
            itemBuilder: (context, index) {
              final data = state.allProducts![index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      CachedNetworkImage(
                        height: 100,
                        width: 100,
                        imageUrl: data.imageUrl.toString(),
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${data.name}"),
                          Text("${data.price}"),
                          Text("${data.description}"),

                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ManageProductScreen(
                                    id: data.id.toString(),
                                  ),
                                ),
                              );
                            },
                            child: Text("Edit"),
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<ProductBloc>().add(
                                    DeleteProduct(data.id.toString()),
                                  );
                            },
                            child: Text("Delete"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
