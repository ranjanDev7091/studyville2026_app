import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'app_route/app_pages.dart';
import 'db/cache/app_preferences.dart';
import 'utils/ssl_override_stub.dart'
if (dart.library.io) 'utils/ssl_override_io.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initSslOverride();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
      overlays: [SystemUiOverlay.top]);
  await AppPrefrence().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        initialRoute: Routes.SPLASH,
        debugShowCheckedModeBanner: false,
        title: 'StudyVille',
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
        theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.transparent,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
            )),
        getPages: AppPages.routes);
  }
}