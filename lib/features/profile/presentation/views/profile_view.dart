import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo_impl.dart';
import 'package:plant_care_pre_release/features/auth/presentation/views/sign_in_view.dart';
import 'package:plant_care_pre_release/features/profile/presentation/manager/profile_cubit.dart';
import 'package:plant_care_pre_release/features/profile/presentation/views/widgets/profile_view_body.dart';


class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(AuthRepoImpl()),
      child: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileSignOutSuccess) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const SignInView()),
              (route) => false,
            );
          } else if (state is ProfileFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        child: const Scaffold(
          body: SafeArea(child: ProfileViewBody()),
        ),
      ),
    );
  }
}
