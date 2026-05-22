import 'package:flutter/material.dart';

import '../../../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  final VoidCallback onEdit;

  final VoidCallback onDelete;

  const ProductCard({
    super.key,
    required this.product,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          Text(
            product.name,

            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            '\$${product.price.toStringAsFixed(2)}',

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xff17379B),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              GestureDetector(
                onTap: onEdit,

                child: const Row(
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      size: 16,
                    ),

                    SizedBox(width: 4),

                    Text(
                      'EDIT',
                    ),
                  ],
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: onDelete,

                child: const Row(
                  children: [
                    Icon(
                      Icons.delete_outline,
                      size: 16,
                      color: Colors.red,
                    ),

                    SizedBox(width: 4),

                    Text(
                      'DELETE',

                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}