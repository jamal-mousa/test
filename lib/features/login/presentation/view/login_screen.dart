import 'package:flutter/material.dart';
import 'package:qualiverse/features/login/presentation/view/widgets/login_body.dart';

// Define the LoginScreen widget, which is a StatelessWidget.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  // Build method to describe the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: LoginBody());
  }
}
