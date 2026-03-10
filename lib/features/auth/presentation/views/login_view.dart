import 'package:flutter/material.dart';
import 'package:podx_flutter/features/auth/presentation/sections/login_form_section.dart';
import 'package:podx_flutter/features/auth/presentation/sections/login_header_section.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LoginHeaderSection(),
              SizedBox(height: 48), // Ample spacing before the inputs
              LoginFormSection(),
            ],
          ),
        ),
      ),
    );
  }
}
