import 'package:flutter/material.dart';
import 'package:qualiverse/features/institutional_accreditation/presentation/view/widgets/institutional_accreditation_body.dart';

// Define a stateless widget for the institutional accreditation screen.
class InstitutionalAccreditationScreen extends StatelessWidget {
  // Constructor for the InstitutionalAccreditationScreen widget.
  const InstitutionalAccreditationScreen({super.key});

  // Build method to describe the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    // The body of the Scaffold is set to the InstitutionalAccreditationBody widget.
    return const Scaffold(body: InstitutionalAccreditationBody());
  }
}
