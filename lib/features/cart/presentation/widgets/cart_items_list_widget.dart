import 'package:flutter/material.dart';
import 'package:podx_flutter/features/cart/data/model/cart_model.dart';
import 'package:podx_flutter/features/cart/presentation/widgets/cart_item_widget.dart';

class CartItemsListWidget extends StatelessWidget {
  final List<CartItemModel> items;
  final Function(String) onIncrement;
  final Function(String) onDecrement;
  final Function(String) onRemove;

  const CartItemsListWidget({
    super.key,
    required this.items,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItemWidget(
          item: item,
          onIncrement: () => onIncrement(item.id),
          onDecrement: () => onDecrement(item.id),
          onRemove: () => onRemove(item.id),
        );
      },
    );
  }
}
