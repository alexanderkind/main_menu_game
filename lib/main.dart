import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:game_main_menu/core/utils/screen/screen_util_init.dart';
import 'package:game_main_menu/generated/colors.gen.dart';
import 'package:game_main_menu/generated/fonts.gen.dart';
import 'package:game_main_menu/presentation/pages/home/home_page.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'generated/l10n.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  /// Сплеш скрин
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  /// Ограничение ориентации
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  /// Режим просмотра
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(ProviderScope(child: DevicePreview(enabled: false, builder: (_) => const MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      mobileSize: Size(917, 412),
      tabletSize: Size(1280, 800),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        localizationsDelegates: [
          AppLocalization.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalization.delegate.supportedLocales,
        locale: Locale('ru'),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: ColorName.color1),
          fontFamily: FontFamily.halvarEng,
        ),
        home: const HomePage(),
      ),
    );
  }
}
