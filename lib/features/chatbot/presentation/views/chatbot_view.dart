import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/current_user_cubit/current_user_cubit.dart';
import 'widgets/chatbot_view_body.dart';

class ChatbotView extends StatelessWidget {
  const ChatbotView({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<CurrentUserCubit>().getCurrentUser();
    return const Scaffold(
      body: SafeArea(child: ChatbotViewBody()),
    );
  }
}
