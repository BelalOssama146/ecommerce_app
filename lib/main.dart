import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_screen.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_screen.dart';
import 'package:ecommerce_app/features/main_layout/ui/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/resources/routes.dart';
import 'di/di.dart';
import 'features/splash/splash_screen.dart';

void main() async{
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,child) => MaterialApp(
      home: child,
      debugShowCheckedModeBanner: false,
        routes: {
          Routes.splash : (_) => SplashScreen(),
          Routes.signIn :(_) => SignInScreen(),
          Routes.signUp : (_) => SignUp(),
          Routes.mainLayout : (_) => MainLayout()
        },
        initialRoute: Routes.mainLayout,
      ),
    );
  }
}

