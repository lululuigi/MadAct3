import 'package:flutter/material.dart';

import '../data/sample_items.dart';
import '../models/item.dart';
import '../widgets/dish_card.dart';
import '../widgets/item_details_dialog.dart';

/// Displays the sample dishes in a responsive, scrollable grid.
class DishGridScreen extends StatelessWidget {
  const DishGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // A fixed tile height gives every card the same footprint. The height grows
    // with the text scale so scaled-up titles and buttons keep their space and
    // the description can shrink instead of overflowing.
    final TextScaler textScaler = MediaQuery.textScalerOf(context);
    final double textScale = (textScaler.scale(16) / 16).clamp(1.0, 2.0);
    final double tileHeight = 310 + (textScale - 1) * 150;

    return Scaffold(
      appBar: AppBar(
        // A short title fits on narrow phones even at 2.0 text scale.
        title: const Text(
          'Kapampangan',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          // The delegate fits as many columns as possible up to 420 logical
          // pixels wide, so the same code works on phones and tablets in both
          // orientations without manual breakpoints.
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 420,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: tileHeight,
          ),
          itemCount: sampleItems.length,
          itemBuilder: (BuildContext context, int index) {
            final Item item = sampleItems[index];
            return DishCard(
              item: item,
              onActionPressed: () => ItemDetailsDialog.show(context, item),
            );
          },
        ),
      ),
    );
  }
}
