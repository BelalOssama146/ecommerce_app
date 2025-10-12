import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
@injectable
class DioUtils{
  Dio getInstance(){
    final options = BaseOptions(
      baseUrl: 'https://ecommerce.routemisr.com',
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 3),
    );
    return Dio(options);
  }
}