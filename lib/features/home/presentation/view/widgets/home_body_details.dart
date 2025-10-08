import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold_home.dart';
import 'package:qualiverse/core/utils/app_colors.dart';
import 'package:qualiverse/features/home/presentation/view/widgets/custom_container.dart';
import 'package:qualiverse/features/home/presentation/view/widgets/hover_button.dart';

class HomeBodyDetails extends StatelessWidget {
  const HomeBodyDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    String imagePath = Theme.of(context).brightness == Brightness.dark
      ? 'assets/images/icon_yes_radius_dark.png' 
      : 'assets/images/icon_yes_radius_light.png';
    return Container
    (
      width: screenWidth,
      height: screenHeight,
      decoration: Theme.of(context).scaffoldBackgroundColor == AppColors.white
          ? const BoxDecoration(color: AppColors.white , boxShadow: [])
          : const BoxDecoration(color: AppColors.black , boxShadow: []),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column
        (
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:  
          [
            Row
            (
              spacing: 32,
              mainAxisAlignment: MainAxisAlignment.center,
              children: 
              [
                CustomScaffoldHome(),
                const Spacer(),
                const HoverButton
                (
                  buttomTitle: "Acreditation", 
                  mainColor: Color(0xFF3B82F6),
                ),
                const HoverButton
                (
                  buttomTitle: "AI Model", 
                  mainColor: AppColors.grey,
                ),    
                          
                      ], 
                    ),
                    Row
                    (
                      children: 
                      [
                        SizedBox(width: screenWidth*0.10),

                        Image.asset(imagePath),
                        Expanded(
                          child: Column
                          (
                            children: 
                            [
                              Text("accreditationQualitySystem".tr() , style: Theme.of(context).textTheme.titleLarge,),
                              Text("AnAcademicSystemThatAimsToEnsureQualityInAcademicProcessesInLineWithInternationalStandards".tr() , style: Theme.of(context).textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                              ),
                              // Text("InAcademicProcessesInLineWithInternationalStandards".tr()),
                              
                            ],
                          ),
                        ),
                        SizedBox(width: screenWidth*0.10),
                        Container
                        (
                          height: screenHeight*0.35,
                          width: screenHeight*0.50,
                          
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20), // الحواف
                            image: const DecorationImage(
                              image: AssetImage("assets/images/rating1.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                       
                        
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    const Expanded(
                      child: Row
                      (
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: 
                        [
                          CustomContainer
                          (
                            imageName: "assets/images/vector1.png",
                            title: "BasicModels",
                            description: "AccessToOfficialQualityProcessTemplates",
                          ),
                          CustomContainer
                          (
                            imageName: "assets/images/Vector2.png",
                            title: "ReportDescription",
                            description: "FollowAccreditationAndQualityProceduresStepByStep",
                          ),
                          CustomContainer
                          (
                            imageName: "assets/images/Vector3.png",
                            title: "Accreditation",
                            description: "PresentinAcademicAndInstitutionalQualityStandardsInASimplifiedManner",
                          ),
                          CustomContainer
                          (
                            imageName: "assets/images/Vector4.png",
                            title: "Evaluation methods",
                            description: "ProvideClearIndicatorsForPerformanceEvaluationAndAccreditation",
                          ),
                        ],
                      ),
                    )


          ],
        ),
      ),
    );
  }
}