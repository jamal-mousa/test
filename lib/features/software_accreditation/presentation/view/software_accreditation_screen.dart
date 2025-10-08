import 'package:flutter/material.dart';
import 'package:qualiverse/features/software_accreditation/presentation/view/widgets/software_accreditation_body.dart';

// Defines a stateless widget for the software accreditation screen.
class SoftwareAccreditationScreen extends StatelessWidget {
  // Constructor for the SoftwareAccreditationScreen widget.
  const SoftwareAccreditationScreen({super.key});

  // Describes the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    // The body of the Scaffold is set to SoftwareAccreditationBody.
    return const Scaffold(body: SoftwareAccreditationBody());
  }
}
