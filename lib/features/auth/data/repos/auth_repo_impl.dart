import 'package:ecommerce_app/features/auth/data/repos/online_data_source.dart';
import '../../domain/repo/auth_repo.dart';

class AuthRepoImpl extends AuthRepo{
  OnlineDataSource onlineDataSource;
  AuthRepoImpl(this.onlineDataSource);
  @override
  void login() {
  }

  @override
  void register() {
  }

}