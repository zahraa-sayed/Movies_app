import 'package:flutter/cupertino.dart';

import '../../features/auth/login/forget_password.dart';
import '../../features/auth/login/login.dart';
import '../../features/auth/register/register.dart';
import '../../features/main_layout/main_layout.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/splash_screen/splash_screen.dart';


abstract class RoutesManager {
  static const String splashScreen = '/splashScreen';
  static const String onBoarding = '/onBoarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String mainLayout = '/mainLayout';
  static const String forgetPassword = '/forgetPassword';

  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case splashScreen :
        {
          return CupertinoPageRoute(builder: (context) => SplashScreen());
        }
      case onBoarding :
        {
          return CupertinoPageRoute(builder: (context) => OnboardingScreen());
        }
      case login :
        {
          return CupertinoPageRoute(builder: (context) => Login());
        }
      case forgetPassword :
        {
          return CupertinoPageRoute(builder: (context) => ForgetPassword());
        }
      case register :
        {
          return CupertinoPageRoute(builder: (context) => Register());
        }
      case mainLayout :
        {
          return CupertinoPageRoute(builder: (context) => MainLayout());
        }
    }
  }
}
