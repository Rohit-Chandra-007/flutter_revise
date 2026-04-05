import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_revise/auth_provider.dart';
import 'package:flutter_revise/cart_item.dart';
import 'package:flutter_revise/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final total = ref.watch(cartTotalProvider);
    final count = ref.watch(totalItemsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Cart'),
        leading: IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => ref.read(authProvider.notifier).logout(),
          tooltip: 'Logout',
        ),
        actions: [
          // Total Items Badge
          Badge(
            label: Text(count.toString()),
            isLabelVisible: count > 0,
            child: const Icon(Icons.shopping_cart),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => ref.read(cartProvider.notifier).clear(),
            tooltip: 'Clear Cart',
          ),
        ],
      ),
      body: Column(
        children: [
          // Products list (Available to add)
          Container(
            padding: const EdgeInsets.all(12),
            alignment: Alignment.centerLeft,
            child: Text(
              'Available Products',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: ListView(
              children: [
                _ProductTile(
                  item: AppCartItem(
                    id: '1',
                    name: 'MacBook Pro',
                    price: 1200.0,
                  ),
                ),
                _ProductTile(
                  item: AppCartItem(id: '2', name: 'iPhone 15', price: 900.0),
                ),
                _ProductTile(
                  item: AppCartItem(id: '3', name: 'AirPods Max', price: 500.0),
                ),
              ],
            ),
          ),
          const Divider(thickness: 2),
          // Cart Items with +/- controls
          Container(
            padding: const EdgeInsets.all(12),
            alignment: Alignment.centerLeft,
            child: Text(
              'Your Shopping Cart ($count items)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: cart.isEmpty
                ? const Center(child: Text('Your cart is empty!'))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        child: ListTile(
                          title: Text(item.name),
                          subtitle: Text(
                            '\$${item.price.toStringAsFixed(2)} each',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Minus Button
                              IconButton(
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .removeItem(item.id),
                              ),
                              // Current Quantity
                              Text(
                                '${item.quantity}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // Plus Button
                              IconButton(
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  color: Colors.green,
                                ),
                                onPressed: () => ref
                                    .read(cartProvider.notifier)
                                    .addItem(item),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // Summary Total
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Payable:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductTile extends ConsumerWidget {
  final AppCartItem item;

  const _ProductTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      elevation: 0,
      color: Colors.grey.shade100,
      child: ListTile(
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: ElevatedButton.icon(
          onPressed: () => ref.read(cartProvider.notifier).addItem(item),
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.deepPurple,
          ),
        ),
      ),
    );
  }
}
