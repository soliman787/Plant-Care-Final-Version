import 'package:flutter/material.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/widgets/sign_in_view_body.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
            backgroundColor: Colors.black87,

      body: SignInViewBody(),
    );
  }
}
