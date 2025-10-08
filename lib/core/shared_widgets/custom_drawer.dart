import 'package:flutter/material.dart';

import '../utils/app_images.dart';

// A custom drawer widget.
class CustomDrawer extends StatelessWidget {
  // Constructor for the CustomDrawer widget.
  const CustomDrawer({super.key});

  // Builds the widget tree for the custom drawer.
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Image.asset(AppImages.drawerImage, fit: BoxFit.cover),
    );
  }
}
