
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import '../screens/ai_advisor/ai_advisor_binding.dart';
import '../screens/ai_advisor/ai_chapters_view.dart';
import '../screens/ai_advisor/ai_chat_view.dart';
import '../screens/home/home_binding.dart';
import '../screens/home/home_view.dart';
import '../screens/login/login_binding.dart';
import '../screens/login/login_view.dart';
import '../screens/magic_scanner/magic_scanner_binding.dart';
import '../screens/magic_scanner/magic_scanner_view.dart';
import '../screens/manual_select/manual_select_binding.dart';
import '../screens/manual_select/manual_select_view.dart';
import '../screens/online_exam/result/result_binder.dart';
import '../screens/online_exam/result/result_view.dart';
import '../screens/otp_veryfy_screen/otp_binding.dart';
import '../screens/otp_veryfy_screen/otp_view.dart';
import '../screens/rc_book_click_master/books_click_event_binding.dart';
import '../screens/rc_book_click_master/books_click_event_view.dart';
import '../screens/splash/splash_binding.dart';
import '../screens/splash/splash_view.dart';
import '../screens/verification/scanunsuccessful/scanfailbinding.dart';
import '../screens/verification/scanunsuccessful/scanfailview.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;
  static const HOME = Routes.HOME;
  static const LOGIN = Routes.LOGIN;
  static const OTP = Routes.OTP;
  static const RESULT = Routes.RESULT;
  static const SCANFAIL = Routes.SCANFAIL;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.OTP,
      page: () => OtpView(),
      binding: OtpBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.RESULT,
      page: () => ResultView(),
      binding: ResultViewBinding(),
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: _Paths.SCANFAIL,
      page: () => const ScanfailView(),
      binding: ScanfailBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.MANUAL_SELECT,
      page: () => const ManualSelectView(),
      binding: ManualSelectBinding(),
      transition: Transition.fadeIn,
    ),   GetPage(
      name: _Paths.MAGIC_SCANNER,
      page: () => const MagicScannerView(),
      binding: MagicScannerBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.START,
      page: () => ScanAgainPage(),
      binding: BookClickEventBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.AI_CHAPTERS,
      page: () => const AiChaptersView(),
      binding: AiAdvisorBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.AI_CHAT,
      page: () => const AiChatView(),
      transition: Transition.fadeIn,
    ),

  ];
}
