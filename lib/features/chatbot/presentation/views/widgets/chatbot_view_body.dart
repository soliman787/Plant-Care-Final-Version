import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/core/utils/styles.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/current_user_cubit/current_user_cubit.dart';
import 'package:plant_care_pre_release/features/chatbot/presentation/views/chat_view.dart';
import 'package:plant_care_pre_release/features/chatbot/presentation/views/widgets/option_card.dart';
import 'package:plant_care_pre_release/generated/assets.dart';

import '../../../../../generated/l10n.dart';

class ChatbotViewBody extends StatelessWidget {
  const ChatbotViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: (){
                Navigator.of(context).pop();
              }, icon: const Icon(Icons.arrow_back_ios_rounded)),
              Padding(
                padding: const EdgeInsets.only(right: 24, left: 24),
                child: BlocBuilder<CurrentUserCubit, CurrentUserState>(
                  builder: (context, state) {
                    if (state is CurrentUserSuccess) {
                      return Text(
                        '${S.of(context).Welcome} ${state.user.name} !',
                        style: Styles.styleBoldLeagueSpartan40.copyWith(
                            color: Colors.white),
                      );
                    }
                    return Text(
                      '${S.of(context).Welcome}',
                      style: Styles.styleBoldLeagueSpartan40.copyWith(
                          color: Colors.white),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 24, left: 24),
                child: RichText(
                  text: TextSpan(
                    children: <TextSpan>[
                      TextSpan(
                        text: '${S.of(context).How} ',
                        style: Styles.styleExtraBold32,
                      ),
                      TextSpan(text: S.of(context).HowTo, style: Styles.styleMedium32),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 100,),
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  Assets.imagesChatbot,
                  height: 280,
                  width: 280,
                ),
              ),
              const SizedBox(height: 14),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                   OptionCard(
                    onTap: (){
                    },
                    color: const Color(0xFF2E372E),
                    icon: Assets.imagesCamera,
                    text: S.of(context).SearchByPhoto,
                  ),
                  OptionCard( onTap: ()
                    {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => const ChatView()));
                    },
                    color: const Color(0xFF4B8A4E),
                    icon: Assets.imagesPen,
                    text: S.of(context).AskAgain,
                  ),
                ],
              ),
              const SizedBox(height: 32),
  
            ],
          ),
        ),
      ],
    );
  }
}
