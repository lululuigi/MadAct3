import 'package:flutter/material.dart';

import '../models/item.dart';

/// A reusable card that shows one item's icon, title, description, and action.
///
/// The callback keeps navigation and dialog logic out of the visual component,
/// so the card can be reused without knowing where it is placed.
class DishCard extends StatelessWidget {
  const DishCard({
    super.key,
    required this.item,
    required this.onActionPressed,
  });

  final Item item;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Card(
      // The grid controls spacing, so the card itself should not add margin.
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                item.icon,
                color: colors.onPrimaryContainer,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            // Expanded lets the description shrink instead of overflowing when
            // the grid tile is short or the user has large text enabled.
            Expanded(
              child: Text(
                item.description,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onActionPressed,
                child: Text(
                  item.actionLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
