import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/dio_utils.dart';
import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
import 'package:ecommerce_app/features/auth/data/models/auth_response_dm.dart';
import 'package:injectable/injectable.dart';
import 'online_data_source.dart';

@Injectable(as: OnlineDataSource)
class OnlineDataSourceImpl extends OnlineDataSource {
  DioUtils dioUtils;
  OnlineDataSourceImpl(this.dioUtils);

  @override
  Future<Either<Failure, AuthResponse>> login(String email, String password) async {
    try {
      Dio dio = dioUtils.getInstance();
      Response response = await dio.post("/api/v1/auth/signin", data: {
        "email": email,
        "password": password,
      },options: Options(
          validateStatus: (status) => true
      ),
      );
      //print("Login API raw response: ${response.data}");
      AuthResponse loginResponse = AuthResponse.fromJson(response.data);
      //todo: Save token :
      SharedPreferencesUtils.saveData(key: "token", value: loginResponse.token);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(loginResponse);
      } else {
        return Left(Failure(loginResponse.message ?? AppConstants.defaultErrorMessage));
      }
    } catch (e) {
     // print("Login API error: $e");
      return Left(Failure(AppConstants.defaultErrorMessage));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> register(
      String name, String email,
      String password,String rePassword, String phoneNum) async {
    try {
      Dio dio = dioUtils.getInstance();
      Response response = await dio.post("/api/v1/auth/signup", data: {
        "name": name,
        "email": email,
        "password": password,
        "rePassword": rePassword,
        "phone":phoneNum,},
        options: Options(
            validateStatus: (status) => true
        ),
      );
    //  print("Register API raw response: ${response.data}");
      AuthResponse registerResponse = AuthResponse.fromJson(response.data);
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Right(registerResponse);
      } else {
        return Left(Failure(registerResponse.message ?? AppConstants.defaultErrorMessage));
      }
    } catch (e) {
    //  print("Register API error: $e");
      return Left(Failure(AppConstants.defaultErrorMessage));
    }
  }
}