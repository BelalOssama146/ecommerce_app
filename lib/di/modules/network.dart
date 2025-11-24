import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
@module
abstract class NetworkModule{
  @singleton
  InternetConnectionChecker getInternet() => InternetConnectionChecker.instance;
}