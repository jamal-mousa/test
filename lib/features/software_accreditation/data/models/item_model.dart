import '../../../../core/utils/app_images.dart';

// Item data model.
class ItemModel {
  // Item title.
  final String title;

  // Light theme image path.
  final String imageLight;

  // Dark theme image path.
  final String imageDark;

  // Optional tap callback.
  final void Function()? onTap;

  // Constructor for [ItemModel].
  ItemModel({
    required this.title,
    required this.imageLight,
    required this.imageDark,
    this.onTap,
  });
}

// List of software accreditation items.
final List<ItemModel> softwareItems = [
  ItemModel(
    title: "programMessageAndManagement",
    imageLight: AppImages.iconFolder,
    imageDark: AppImages.iconFolderDark,
  ),
  ItemModel(
    title: "programDesign",
    imageLight: AppImages.programDesign,
    imageDark: AppImages.programDesignDark,
  ),
  ItemModel(
    title: "teachingLearningAndAssessment",
    imageLight: AppImages.teaching,
    imageDark: AppImages.teachingDark,
  ),
  ItemModel(
    title: "facultyAndSupportStaff",
    imageLight: AppImages.person,
    imageDark: AppImages.personDark,
  ),
  ItemModel(
    title: "resourcesLearningResourcesAndFacilities",
    imageLight: AppImages.resources,
    imageDark: AppImages.resourcesDark,
  ),
  ItemModel(
    title: "qualityAssessmentAndAssurance",
    imageLight: AppImages.star,
    imageDark: AppImages.starDark,
  ),
  ItemModel(
    title: "studentAndLearners",
    imageLight: AppImages.person,
    imageDark: AppImages.personDark,
  ),
];
