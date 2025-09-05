import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/sign_up_cubit/sign_up_cubit.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/sign_in_view.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/widgets/auth_custom_button.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/widgets/custom_text_field.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/home_view.dart';
import 'package:plant_care_pre_release/generated/assets.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User Registered Successfully')),
          );
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => HomeView()),
          );
        } else if (state is SignUpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is SignUpLoading,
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
                        const SizedBox(height: 57),
                        Center(child: Image.asset(Assets.imagesLogo, height: 100)),
                        const SizedBox(height: 20),
                        Center(
                          child: Text(
                            'Register',
                            style: Styles.styleBold36.copyWith(color: Colors.white),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          'Name',
                          style: Styles.styleMedium20.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 15),
                        CustomTextFormField(
                          controller: _nameController,
                          hint: 'Name',
                          icon: Assets.imagesProfilepng,
                          passwordField: false,
                          validator: _validateName,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 32),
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
                        const SizedBox(height: 32),
                        Text(
                          'Password',
                          style: Styles.styleMedium20.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 15),
                        CustomTextFormField(
                          controller: _passwordController,
                          hint: ' Password',
                          icon: Assets.imagesLock,
                          passwordField: true,
                          validator: _validatePassword,
                          textInputAction: TextInputAction.done,
                        ),
                        const SizedBox(height: 70),
                        AuthCustomButton(
                          text: 'Register',
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<SignUpCubit>().signUp(
                                    name: _nameController.text,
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
                                'I already have an account ?',
                                style: Styles.styleSemiBoldLeagueSpartan16.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => const SignInView(),
                                    ),
                                  );
                                },
                                icon: Text(
                                  'Sign In',
                                  style: Styles.styleBoldLeagueSpartan16.copyWith(
                                    color: const Color(0xFF43A047),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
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

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name Required';
    }
    if (value.length < 2) {
      return 'Name must be two character at least';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter email in correct format';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'password is required ';
    }
    if (value.length < 8) {
      return 'Password must be 8 character at least';
    }
    return null;
  }
}
