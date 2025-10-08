import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../shared_widgets_model/drop_button_model.dart';
import 'custom_drop_button.dart';
import 'custom_text.dart';

/// A widget that displays a title and a custom dropdown button.
class CustomDropButtonAndTitle extends StatelessWidget {
  /// Creates a [CustomDropButtonAndTitle] widget.
  const CustomDropButtonAndTitle({
    super.key,
    required this.dropButtonModel,
    required this.title,
  });

  /// The model for the custom dropdown button.
  final DropButtonModel dropButtonModel;

  /// The title to be displayed above the dropdown button.
  final String title;

  @override
  Widget build(BuildContext context) {
    Locale locale = WidgetsBinding.instance.platformDispatcher.locale;
    return SizedBox(
      width: 592.w,
      child: ListTile(
        title: Padding(
          padding: const EdgeInsets.only(bottom: 3),
          child: CustomText(
            title: title.tr(),
            textStyle: Theme.of(context).textTheme.headlineSmall!,
          ),
        ),
        subtitle: CustomDropButton(
          dropButtonModel: DropButtonModel(
            selectedData: dropButtonModel.selectedData,
            listOfData: dropButtonModel.listOfData,
            hintText: dropButtonModel.hintText,
          ),
        ),
      ),
    );
  }
}
