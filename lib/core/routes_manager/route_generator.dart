import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_screen.dart';
import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_screen.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_screen.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/main_layout/ui/main_layout.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/categories_tab.dart';
import 'package:ecommerce_app/features/product_details/products_details.dart';
import 'package:ecommerce_app/features/products_screen/products_screen.dart';
import 'package:ecommerce_app/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class RouteGenerator{
  static Route<dynamic> getRoute(RouteSettings settings){
    switch(settings.name){
      case Routes.splash :
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case Routes.signIn :
        return MaterialPageRoute(builder: (_) => const SignInScreen());

      case Routes.signUp :
        return MaterialPageRoute(builder: (_) => const SignUpScreen());

      case Routes.mainLayout :
        return MaterialPageRoute(builder: (_) => const MainLayoutScreen());

      case Routes.cart :
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case Routes.categories :
        return MaterialPageRoute(builder: (_) => const CategoriesTabScreen());

      case Routes.productsDetails : {
        ProductEntity product = settings.arguments as ProductEntity;
        return MaterialPageRoute(builder: (_) =>  ProductsDetails(product));
      }

      case Routes.productsScreen : {
       String categoryId = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => ProductsScreen(categoryId: categoryId,));
        
      }
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text('No Route Found'),
        ),
        body: const Center(child: Text('No Route Found')),
      ),
    );
  }
}