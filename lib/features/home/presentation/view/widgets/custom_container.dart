import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:qualiverse/core/utils/app_colors.dart';

class CustomContainer extends StatefulWidget {
  const CustomContainer
  (
    {
      super.key , 
      required this.imageName, 
      required this.title, 
      required this.description
    }
  );
  final String imageName;
  final String title;
  final String description;

  @override
  State<CustomContainer> createState() => _CustomContainerState();
}

class _CustomContainerState extends State<CustomContainer> {
  
  bool isHoverind = false;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // final screenHeight = MediaQuery.of(context).size.height;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (event) => setState(() => isHoverind = true),
      onExit: (event) => setState(() => isHoverind = false),
      child: GestureDetector
      (
        child: Container
        (
          width: screenWidth*0.20,
          // height: screenHeight*0.37,
          decoration: BoxDecoration
          (
            color: isHoverind ? Colors.blueGrey
            : Theme.of(context).scaffoldBackgroundColor == AppColors.white
            ? AppColors.white
            : AppColors.black,
            // color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
            // ? AppColors.white
            // : AppColors.black,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding
          (
            padding: const EdgeInsets.all(16.0),
            child: Column
            (
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: 
              [
                Image.asset
                (
                  widget.imageName, 
                  height: 64, 
                  width: 64,
                  color: Theme.of(context).scaffoldBackgroundColor == AppColors.white 
                    ? const Color(0xFF1E3A8A) 
                    : AppColors.white,
                ),
                // Icon(widget.iconName as IconData?, size: 64, color: Theme.of(context).scaffoldBackgroundColor == AppColors.white ? Colors.blue : AppColors.white,),
                
                Text(widget.title.tr(), style: Theme.of(context).textTheme.displaySmall,
                textAlign: TextAlign.center,),
                Text( widget.description.tr(), style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    )
;
  }
}