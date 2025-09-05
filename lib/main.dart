import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:plant_care_pre_release/core/networking/api_constant.dart';
import 'package:plant_care_pre_release/core/services/geo_location_services.dart';
import 'package:plant_care_pre_release/core/utils/app_router.dart';
import 'package:plant_care_pre_release/core/services/permission_service.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo_impl.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/sign_in_cubit/sign_in_cubit.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/sign_up_cubit/sign_up_cubit.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/current_user_cubit/current_user_cubit.dart';
import 'package:plant_care_pre_release/features/crops_map/presentation/manager/cubit/crops_georaphy_map_cubit.dart';
import 'package:plant_care_pre_release/features/home/presentation/manager/cubits/home_cubit.dart';
import 'package:plant_care_pre_release/features/home/data/repos/home_repo_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/local/cache_helper.dart';
import 'features/chatbot/presentation/manager/chat_cubit.dart';
import 'features/crops_map/data/repos/crops_map_repo_impl.dart';
import 'features/profile/presentation/manager/settings_cubit.dart';
import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final permissionService = PermissionService();
  await permissionService.requestLocationPermission();
  await CacheHelper.init();

  await Supabase.initialize(
    url: ApiConstants.SUPABASE_URL,
    anonKey: ApiConstants.SUPABASE_ANON_KEY,
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness:
          Brightness.dark, 
    ),
  );

  // runApp(
  //   DevicePreview(
  //     enabled: true,
  //     builder: (context) => const PlantCareUt(),
  //   ),
  // );
  runApp(const PlantCareUt());
}


class PlantCareUt extends StatelessWidget {
  const PlantCareUt({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (ctx) => SettingsCubit()),
        BlocProvider(create: (ctx) => ChatCubit()),
        BlocProvider(
          create: (ctx) => CropsGeographyMapCubit(
            GeolocationService(),
            CropsMapRepoImpl(),
          ),
        ),
        BlocProvider(create: (ctx) => HomeCubit(HomeRepoImpl())),
        BlocProvider(create: (ctx) => SignInCubit(AuthRepoImpl())),
        BlocProvider(create: (ctx) => SignUpCubit(AuthRepoImpl())),
        BlocProvider(create: (ctx) => CurrentUserCubit(AuthRepoImpl())),
      ],
      child: const _AppWithLocale(),
    );
  }
}

class _AppWithLocale extends StatelessWidget {
  const _AppWithLocale();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<SettingsCubit, SettingsState, Locale>(
      selector: (state) {
        if (state is LocaleChanged) {
          return state.locale;
        }
        return context.read<SettingsCubit>().locale;
      },
      builder: (context, locale) {
        return MaterialApp.router(
          routerConfig: AppRouter.router,
          color: Colors.black87,
          theme: ThemeData(
            iconTheme: const IconThemeData(color: Colors.white),
            appBarTheme: const AppBarTheme(
              iconTheme: IconThemeData(color: Colors.white),
              color: Colors.black87,
            ),
            scaffoldBackgroundColor: Colors.black87,
          ),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          debugShowCheckedModeBanner: false,
          locale: locale,
        );
      },
    );
  }
}
