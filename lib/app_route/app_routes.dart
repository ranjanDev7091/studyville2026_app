part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const START = _Paths.START;
  static const HOME = _Paths.HOME;
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const OTP = _Paths.OTP;
  static const RESULT = _Paths.RESULT;
  static const SCANFAIL = _Paths.SCANFAIL;
  static const MANUAL_SELECT = _Paths.MANUAL_SELECT;
  static const MAGIC_SCANNER = _Paths.MAGIC_SCANNER;
  static const AI_CHAPTERS = _Paths.AI_CHAPTERS;
  static const AI_CHAT = _Paths.AI_CHAT;

}

abstract class _Paths {
  static const SPLASH = '/splash';
  static const HOME = '/home';
  static const START = '/landing';
  static const LOGIN = '/login';
  static const OTP = '/otp';
  static const RESULT = '/result';
  static const SCANFAIL = '/scannfail';
  static const MANUAL_SELECT = '/manual_select';
  static const MAGIC_SCANNER = '/magic_scanner';
  static const AI_CHAPTERS = '/ai_chapters';
  static const AI_CHAT = '/ai_chat';
}
