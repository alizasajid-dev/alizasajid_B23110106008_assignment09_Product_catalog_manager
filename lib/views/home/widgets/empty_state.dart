import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final VoidCallback onPressed;

  const EmptyState({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 24,
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            Container(
              height: 100,
              width: 100,

              decoration: BoxDecoration(
                color:
                    const Color(0xffF5F7FA),

                borderRadius:
                    BorderRadius.circular(24),
              ),

              child: const Icon(
                Icons.inventory_2_outlined,
                size: 50,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'No products found',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Your workspace is currently a clean slate. Start by adding your first product to the repository.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 28),

            ElevatedButton.icon(
              onPressed: onPressed,

              icon: const Icon(Icons.add),

              label:
                  const Text('Add Product'),
            ),
          ],
        ),
      ),
    );
  }
}