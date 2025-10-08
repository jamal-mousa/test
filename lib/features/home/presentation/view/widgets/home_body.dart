import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:qualiverse/core/utils/app_colors.dart';
import 'package:qualiverse/features/home/presentation/view/side_bar.dart';
import 'package:qualiverse/features/home/presentation/view/widgets/home_body_details.dart';

class HomeBody extends StatelessWidget {
  HomeBody({super.key});

  final AdvancedDrawerController advancedDrawerController = AdvancedDrawerController();

  @override
  Widget build(BuildContext context) {
    return AdvancedDrawer(
     
      backdrop: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: Theme.of(context).scaffoldBackgroundColor == AppColors.white
              ? [
                  const Color(0xFF76AAFF),
                  const Color(0xFFBDCAE5),
                ]
              : [
                  const Color(0xFF000000),
                  const Color(0xFF1E3A8A)
                ]
          ),
        ),
      ),
      
      openScale: 1.0, // الإبقاء على الحجم الكامل (بدون تصغير)
      openRatio: 0.20, // نسبة عرض القائمة
      animationCurve: Curves.easeInOut,
      rtlOpening: false,
      controller: advancedDrawerController,
      backdropColor: Colors.transparent,
      animationDuration: const Duration(milliseconds: 10),
      childDecoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        boxShadow: [],
      ),
      drawer: const SideBar(),
      child: ValueListenableBuilder<AdvancedDrawerValue>(
        valueListenable: advancedDrawerController,
builder: (context, value, child) {

  final double slideAmount = value.visible ? 150.0 : 0.0;
  return Transform.translate(
    offset: Offset(0, slideAmount),
    child: const HomeBodyDetails()
  );
        },
      ),
    );
  }

  void drawerControl() {
    advancedDrawerController.showDrawer();
  }
}