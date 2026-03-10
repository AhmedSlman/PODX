import 'package:flutter/material.dart';
import 'package:podx_flutter/features/auth/presentation/sections/register_form_section.dart';
import 'package:podx_flutter/features/auth/presentation/sections/register_header_section.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RegisterHeaderSection(),
              SizedBox(height: 48), // Ample spacing before the inputs
              RegisterFormSection(),
            ],
          ),
        ),
      ),
    );
  }
}
