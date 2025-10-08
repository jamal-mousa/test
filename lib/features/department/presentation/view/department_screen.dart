import 'package:flutter/material.dart';
import 'package:qualiverse/features/department/presentation/view/widgets/department_body.dart';

// DepartmentScreen is a stateless widget that displays the department page.
class DepartmentScreen extends StatelessWidget {
  // Constructor for DepartmentScreen.
  const DepartmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Returns a Scaffold widget containing the DepartmentBody.
    return const Scaffold(body: DepartmentBody());
  }
}
