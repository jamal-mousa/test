import 'package:flutter/material.dart';

import '../shared_widgets_model/text_field_model.dart';

// Define a custom text form field widget.
class CustomTextFormField extends StatelessWidget {
  // Constructor for the custom text form field widget.
  const CustomTextFormField({super.key, required this.textFieldModel});

  // Declare a final variable to hold the text field model.
  final TextFieldModel textFieldModel;

  // Build method for the custom text form field widget.
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: textFieldModel.onTap,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: textFieldModel.keyboardType,
      controller: textFieldModel.controller,
      validator: textFieldModel.validator,
      focusNode: textFieldModel.focusNode,
      onFieldSubmitted: textFieldModel.onFieldSubmitted,
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () => textFieldModel.controller.clear(),
          child: Icon(
            Icons.clear,
            color: Theme.of(context).inputDecorationTheme.suffixIconColor,
          ),
        ),
        hintText: textFieldModel.hintText,
        hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
        enabledBorder: Theme.of(context).inputDecorationTheme.enabledBorder,
        focusedBorder: Theme.of(context).inputDecorationTheme.focusedBorder,
        errorBorder: Theme.of(context).inputDecorationTheme.errorBorder,
        focusedErrorBorder: Theme.of(
          context,
        ).inputDecorationTheme.focusedErrorBorder,
        errorStyle: Theme.of(context).inputDecorationTheme.errorStyle,
      ),
    );
  }
}
