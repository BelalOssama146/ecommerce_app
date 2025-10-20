import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_screen.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_screen.dart';
import 'package:ecommerce_app/features/main_layout/ui/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/resources/routes.dart';
import 'di/di.dart';
import 'features/splash/splash_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await SharedPreferencesUtils.init();
  var token =SharedPreferencesUtils.getData(key: "token");
  String route;
  if(token == null){
    route = Routes.splash;
  }else{
    route = Routes.mainLayout;
  }
  runApp(MyApp(route: route,));
}

class MyApp extends StatelessWidget {
  final String route;
  const MyApp({super.key,required this.route});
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
        initialRoute: route,
      ),
    );
  }
}

