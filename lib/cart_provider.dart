import 'package:flutter_revise/cart_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cart_provider.g.dart';

@riverpod
class Cart extends _$Cart {
  @override
  List<AppCartItem> build() => [];

  void addItem(AppCartItem item) {
    final index = state.indexWhere((i) => i.id == item.id);

    if (index != -1) {
      state = [
        for (final (i, current) in state.indexed)
          if (i == index)
            current.copyWith(quantity: current.quantity + 1)
          else
            current,
      ];
    } else {
      state = [...state, item];
    }
  }

  void removeItem(String id) {
    state = [
      for (final item in state)
        if (item.id == id)
          if (item.quantity > 1)
            item.copyWith(quantity: item.quantity - 1)
          else
            ...[]
        else
          item,
    ];
  }

  void clear() => state = [];
}

@riverpod
double cartTotal(Ref ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (total, item) => total + (item.price * item.quantity));
}

@riverpod
int totalItems(Ref ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (total, item) => total + item.quantity);
}
