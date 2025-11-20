import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/app_theme.dart';
import 'package:nas_iii/core/utils/local_service.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/l10n.dart';

Future<void> main() async {
  // debugPaintSizeEnabled = true;

  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );

  await AppStorage().init();
  final localeService = Get.put(LocaleService());

  runApp(MyApp(localeService));
}

class MyApp extends StatelessWidget {
  final LocaleService localeService;

  const MyApp(this.localeService, {super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        SizeConfig.init(context);
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(textScaler: TextScaler.noScaling),
          child: GetMaterialApp(
            builder: (context, child) {
              return SafeArea(top: false, bottom: Platform.isAndroid, child: child!);
            },
            checkerboardOffscreenLayers: false,
            checkerboardRasterCacheImages: false,
            debugShowCheckedModeBanner: false,
            title: 'Nas',
            locale: localeService.getLocale(),
            fallbackLocale: const Locale('en'),
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            theme: AppTheme.light.copyWith(
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                elevation: 0,
                iconTheme: IconThemeData(color: Colors.black),
                titleTextStyle: TextStyle(color: Colors.black),
                systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: Brightness.dark,
                  systemNavigationBarColor: Colors.white,
                  systemNavigationBarIconBrightness: Brightness.dark,
                ),
              ),
              colorScheme: ColorScheme.fromSwatch().copyWith(
                brightness: Brightness.light,
                primary: Colors.white,
                secondary: Colors.black,
              ),
            ),
            darkTheme: AppTheme.light,
            themeMode: ThemeMode.light,
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
          ),
        );
      },
    );
  }
}
