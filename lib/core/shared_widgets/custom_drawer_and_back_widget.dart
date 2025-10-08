import 'package:flutter/material.dart';

import 'custom_drawer.dart';
import 'custom_icon_back.dart';

// Widget that combines a custom drawer and a back icon.
class CustomDrawerAndBackWidget extends StatelessWidget {
  const CustomDrawerAndBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // Row to display drawer, space, and back icon.
      child: Row(
        children: [CustomDrawer(), SizedBox(width: 50), CustomIconBack()],
      ),
    );
  }
}
