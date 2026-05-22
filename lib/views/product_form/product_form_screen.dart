import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../models/product.dart';
import '../../providers/product_provider.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({
    super.key,
    this.product,
  });

  @override
  State<ProductFormScreen> createState() =>
      _ProductFormScreenState();
}

class _ProductFormScreenState
    extends State<ProductFormScreen> {
  final _formKey =
      GlobalKey<FormState>();

  late final TextEditingController
      _nameController;

  late final TextEditingController
      _priceController;

  bool _isSaving = false;

  bool get _isEditing =>
      widget.product != null;

  @override
  void initState() {
    super.initState();

    _nameController =
        TextEditingController(
      text: widget.product?.name ?? '',
    );

    _priceController =
        TextEditingController(
      text: widget.product?.price
              .toString() ??
          '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();

    _priceController.dispose();

    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final product = Product(
      id: widget.product?.id,

      name:
          _nameController.text.trim(),

      price: double.parse(
        _priceController.text.trim(),
      ),
    );

    if (_isEditing) {
      await context
          .read<ProductProvider>()
          .updateProduct(product);
    } else {
      await context
          .read<ProductProvider>()
          .addProduct(product);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? 'Edit Product'
              : 'Add Product',
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              // PRODUCT NAME

              TextFormField(
                controller:
                    _nameController,

                decoration:
                    const InputDecoration(
                  hintText:
                      'Product Name',
                ),

                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return 'Please enter product name';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // PRICE

              TextFormField(
                controller:
                    _priceController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration:
                    const InputDecoration(
                  hintText: 'Price',
                ),

                validator: (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return 'Please enter price';
                  }

                  if (double.tryParse(
                          value) ==
                      null) {
                    return 'Enter valid price';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 32),

              // SAVE BUTTON

              ElevatedButton(
                onPressed:
                    _isSaving
                        ? null
                        : _save,

                child:
                    _isSaving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child:
                                CircularProgressIndicator(
                              color:
                                  Colors.white,
                              strokeWidth:
                                  2,
                            ),
                          )
                        : Text(
                            _isEditing
                                ? 'Save Changes'
                                : 'Save Product',
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}