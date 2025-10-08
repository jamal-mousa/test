import 'package:flutter/material.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold_top.dart';
import 'package:qualiverse/features/accreditation/presentation/view/widgets/accreditation_definition.dart';

import 'accreditation_buttons.dart';

// Define AccreditationBody class, a stateless widget.
class AccreditationBody extends StatelessWidget {
  // Constructor for AccreditationBody.
  const AccreditationBody({super.key});

  @override
  Widget build(BuildContext context) {
    // Return a CustomScaffold widget.
    return const CustomScaffold(
      // Define the widget property with a Column.
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Add CustomScaffoldTop widget.
          CustomScaffoldTop(),
          SizedBox(height: 10),
          // Add AccreditationDefinition widget.
          AccreditationDefinition(),
          SizedBox(height: 20),
          // Add AccreditationBottomBody widget.
          AccreditationBottomBody(),
        ],
      ),
    );
  }
}
