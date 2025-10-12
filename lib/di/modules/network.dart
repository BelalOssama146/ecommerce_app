import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
@module
abstract class NetworkModule{
  @singleton
  InternetConnectionChecker getInternet() => InternetConnectionChecker.instance;
}