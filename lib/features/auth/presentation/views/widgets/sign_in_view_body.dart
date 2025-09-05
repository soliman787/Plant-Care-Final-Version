import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/sign_in_cubit/sign_in_cubit.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/sign_up_view.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/widgets/auth_custom_button.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/widgets/custom_text_field.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/home_view.dart';
import 'package:plant_care_pre_release/generated/assets.dart';

class SignInViewBody extends StatefulWidget {
  const SignInViewBody({super.key});

  @override
  State<SignInViewBody> createState() => _SignInViewBodyState();
}

class _SignInViewBodyState extends State<SignInViewBody> {
  bool isObscureText = true;
  GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login Successfully')),
          );
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
        } else if (state is SignInFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is SignInLoading,
          progressIndicator: const CircularProgressIndicator(
            color: Color(0xFF43A047),
          ),
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: height > 1136 ? 130 : 50),
                        Center(child: Image.asset(Assets.imagesLogo, height: 100)),
                        const SizedBox(height: 20),
                        Center(
                          child: Text(
                            'Sign In',
                            style: Styles.styleBold36.copyWith(color: Colors.white),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          'Email',
                          style: Styles.styleMedium20.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 15),
                        CustomTextFormField(
                          controller: _emailController,
                          hint: 'Email',
                          icon: Assets.imagesSms,
                          passwordField: false,
                          validator: _validateEmail,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 30),
                        Text(
                          'Password',
                          style: Styles.styleMedium20.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _passwordController,
                          hint: 'Password',
                          passwordField: true,
                          
                          icon: Assets.imagesLock,
                          validator: _validatePassword,
                          textInputAction: TextInputAction.done,
                        ),
                        const SizedBox(height: 50),
                        AuthCustomButton(
                          text: 'Sign In',
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<SignInCubit>().signIn(
                                    email: _emailController.text,
                                    password: _passwordController.text,
                                  );
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "I don't have account",
                                style: Styles.styleSemiBoldLeagueSpartan16.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => const SignUpView(),
                                    ),
                                  );
                                },
                                icon: Text(
                                  'Register',
                                  style: Styles.styleBoldLeagueSpartan16.copyWith(
                                    color: const Color(0xFF43A047),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter email in correct format';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be 8 character at least';
    }
    return null;
  }
}
