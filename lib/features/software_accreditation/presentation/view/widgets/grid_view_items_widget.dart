import 'package:flutter/material.dart';

import '../../../data/models/item_model.dart';
import 'item_widget.dart';

// Define a stateless widget for displaying items in a grid view.
class GridViewItemsWidget extends StatelessWidget {
  // Constructor for the widget.
  const GridViewItemsWidget({
    super.key,
    required this.items,
    required this.crossAxisCount,
  });

  // List of items to be displayed.
  final List<ItemModel> items;

  // Number of items in each row of the grid.
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    // Build a grid view using GridView.builder.
    return GridView.builder(
      // Allow the grid view to shrink to fit its content.
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: crossAxisCount == 3 ? 4 : 2.3,
      ),
      itemBuilder: (context, index) {
        // Build each item in the grid using the ItemWidget.
        return ItemWidget(itemModel: items[index]);
      },
      itemCount: items.length,
    );
  }
}
