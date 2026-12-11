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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              // The icon, title, and description form one screen-reader node.
              // Excluding their individual semantics avoids reading the same
              // content twice. The full description is used here even if the
              // visible text is truncated with an ellipsis.
              child: Semantics(
                container: true,
                label: '${item.title}. ${item.description}',
                child: ExcludeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // The icon is decorative because the title conveys the
                      // same information.
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: colors.primaryContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          item.icon,
                          color: colors.onPrimaryContainer,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Expanded lets the description shrink and ellipsize
                      // instead of overflowing when the tile is short or text
                      // is scaled up.
                      Expanded(
                        child: Text(
                          item.description,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // The visible label alone would be ambiguous out of context, so
            // the accessible label includes the dish name. The semantics tap
            // action mirrors the button so screen readers can activate it.
            Semantics(
              button: true,
              label: '${item.actionLabel}: ${item.title}',
              onTap: onActionPressed,
              excludeSemantics: true,
              child: SizedBox(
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
            ),
          ],
        ),
      ),
    );
  }
}
