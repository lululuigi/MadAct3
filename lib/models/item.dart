import 'package:flutter/widgets.dart';

/// Immutable data used to render one dish card.
///
/// Keeping the model free of layout details lets the same item be reused by
/// the grid and by the detail dialog.
class Item {
  const Item({
    required this.title,
    required this.description,
    required this.icon,
    required this.actionLabel,
  });

  /// Name of the dish, used as the card heading.
  final String title;

  /// Short plain-English description shown on the card and in the dialog.
  final String description;

  /// A built-in Material icon that visually represents the dish.
  final IconData icon;

  /// Text for the card's action button.
  final String actionLabel;
}
