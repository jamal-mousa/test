import 'package:flutter/material.dart';
import 'package:qualiverse/core/utils/app_colors.dart';

class HoverButton extends StatefulWidget {
  const HoverButton({super.key , required this.buttomTitle, required this.mainColor});
  final String buttomTitle;
  final Color mainColor ;

  @override
  State<HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<HoverButton> {
  bool _isHovered = false;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 50,
      child: ElevatedButton(
        onPressed: () {},
        onHover: (isHovered) {
          setState(() {
            _isHovered = isHovered;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: _isHovered ? 
          Theme.of(context).scaffoldBackgroundColor == AppColors.white?
          AppColors.black 
          :AppColors.white
          : widget.mainColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: Text(
          widget.buttomTitle,
          style: TextStyle(
            color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                ? AppColors.white
                : AppColors.black,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}