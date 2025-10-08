import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qualiverse/core/shared_widgets/custom_sidebar_drawer.dart';
import 'package:qualiverse/core/utils/app_colors.dart';
import 'package:qualiverse/routing/app_routes.dart';
// import 'package:qualiverse/features/login/presentation/view/login_screen.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return SafeArea
      (
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column
            (
              // 0xFFF3F4F6
              // 0xFF1E3A8A
              // mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomSidebarDrawer(),
                SizedBox
                (
                  height: screenHeight * .04,
                ),
                ListTile(
                  onTap: () 
                  {
                    context.go(AppRoutes.loginScreen);
                  },
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/home1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    :const Color(0xFFF3F4F6)
                  ),
                  title: Text('Home', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),
                SizedBox
                (
                  height: screenHeight * .05,
                ),
                ListTile(
                  onTap: () {},
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/dashboard1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    :const Color(0xFFF3F4F6)
                  ),
                  title: Text('Dashboard', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),
                SizedBox
                (
                  height: screenHeight * .05,
                ),
                ListTile(
                  onTap: () {},
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/ai_model1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    :const Color(0xFFF3F4F6)
                  ),
                  title: Text('AI Model', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),SizedBox
                (
                  height: screenHeight * .05,
                ),
                ListTile(
                  onTap: () {},
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/curricula1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    :const Color(0xFFF3F4F6)
                  ),
                  title: Text('Curricula', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),
                SizedBox
                (
                  height: screenHeight * .05,
                ),
                ListTile(
                  onTap: () {},
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/accreditation1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    : const Color(0xFFF3F4F6)
                  ),
                  title: Text('Accredition', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),
                SizedBox
                (
                  height: screenHeight * .05,
                ),
                ListTile(
                  onTap: () {},
                  leading: ImageIcon
                  (
                    const AssetImage
                    (
                      'assets/images/setting1.png'
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? const Color(0xFF1E3A8A)
                    :const Color(0xFFF3F4F6)
                  ),
                  title: Text('Setting', style: TextStyle
                  (
                    color: Theme.of(context).scaffoldBackgroundColor == AppColors.white
                    ? AppColors.white
                    : AppColors.black
                  ),
                  ),
                ),
                
              ],
            ),
          ),
        )
      );
  }
}