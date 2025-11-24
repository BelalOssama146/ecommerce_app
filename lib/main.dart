import 'package:ecommerce_app/core/routes_manager/route_generator.dart';
import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/routes_manager/routes.dart';
import 'di/di.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await SharedPreferencesUtils.init();
  var token = SharedPreferencesUtils.getData(key: "token");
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
      builder: (context,child) => BlocProvider(
        create: (_) => getIt<CartCubit>(),
        child: MaterialApp(
        home: child,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RouteGenerator.getRoute,
        initialRoute: route,
        ),
      ),
    );
  }
}

