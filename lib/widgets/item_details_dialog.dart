import 'package:flutter/material.dart';

import '../models/item.dart';

/// Modal dialog showing the full details for one dish.
class ItemDetailsDialog extends StatelessWidget {
  const ItemDetailsDialog({super.key, required this.item});

  final Item item;

  /// Shows the dialog above the current screen.
  static Future<void> show(BuildContext context, Item item) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) => ItemDetailsDialog(item: item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return AlertDialog(
      // Scrollable content prevents a vertical overflow when text is large or
      // the screen is short.
      scrollable: true,
      icon: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(item.icon, color: colors.onPrimaryContainer, size: 32),
      ),
      title: Text(
        item.title,
        textAlign: TextAlign.center,
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      content: Text(
        item.description,
        style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
