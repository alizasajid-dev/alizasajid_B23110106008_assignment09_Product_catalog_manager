import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../providers/product_provider.dart';

import '../product_form/product_form_screen.dart';

import 'widgets/empty_state.dart';
import 'widgets/loading_state.dart';
import 'widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

   Future.microtask(() {
  if (!mounted) return;

  context
      .read<ProductProvider>()
      .fetchProducts();
});
  }

  Future<void> _showDeleteDialog(
    String id,
  ) async {
    final confirm =
        await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
              const Text('Delete Product'),

          content: const Text(
            'Are you sure you want to delete this product?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child: const Text(
                'Cancel',
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              child: const Text(
                'Delete',
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
  if (!mounted) return;

  await context
      .read<ProductProvider>()
      .deleteProduct(id);
}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Products',
        ),
      ),

      body:
          Consumer<ProductProvider>(
        builder:
            (context, provider, child) {
          // LOADING

          if (provider.isLoading) {
            return const LoadingState();
          }

          // ERROR

          if (provider.hasError) {
            return Center(
              child: Text(
                provider.errorMessage ??
                    'Something went wrong',
              ),
            );
          }

          // EMPTY

          if (provider.isEmpty) {
            return EmptyState(
              onPressed: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                        const ProductFormScreen(),
                  ),
                );
              },
            );
          }

          // PRODUCT LIST

          return Padding(
            padding:
                const EdgeInsets.all(20),

            child: ListView.builder(
              itemCount:
                  provider.products.length,

              itemBuilder:
                  (context, index) {
                final product =
                    provider.products[index];

                return ProductCard(
                  product: product,

                  onEdit: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            ProductFormScreen(
                          product: product,
                        ),
                      ),
                    );
                  },

                  onDelete: () {
                    _showDeleteDialog(
                      product.id!,
                    );
                  },
                );
              },
            ),
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        backgroundColor:
            const Color(0xff17379B),

        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) =>
                  const ProductFormScreen(),
            ),
          );
        },

        icon: const Icon(Icons.add),

        label:
            const Text('ADD PRODUCT'),
      ),
    );
  }
}