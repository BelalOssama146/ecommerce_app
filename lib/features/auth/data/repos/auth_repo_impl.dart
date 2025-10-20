import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/features/auth/data/repos/online_data_source.dart';
import 'package:ecommerce_app/features/auth/domain/models/auth_response_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../domain/repo/auth_repo.dart';
import 'package:dart_either/dart_either.dart';
import '../../../../core/utils/app_error.dart';

@Injectable(as:AuthRepo)
class AuthRepoImpl extends AuthRepo{
  OnlineDataSource onlineDataSource;
  InternetConnectionChecker internetConnectionChecker;
  AuthRepoImpl(this.onlineDataSource,this.internetConnectionChecker);
  @override
  Future<Either<Failure,AuthResponseEntity>> login(String email,String password) async{
    if( await internetConnectionChecker.hasConnection){
      return onlineDataSource.login(email, password);
    }else{
      return Left(Failure(AppConstants.internetErrorMessage));
    }
  }

  @override
  Future<Either<Failure,AuthResponseEntity>> register(String name, String email,
      String password,String rePassword, String phoneNum) async{
      if(await internetConnectionChecker.hasConnection){
        return await onlineDataSource.register(name, email, password, rePassword, phoneNum);
      }else{
        return Left(Failure(AppConstants.internetErrorMessage));
      }
  }
}