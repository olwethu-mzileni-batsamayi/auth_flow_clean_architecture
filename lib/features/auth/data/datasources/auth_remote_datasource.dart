import 'package:auth_flow_clean_architecture/core/error/exceptions.dart';
import 'package:auth_flow_clean_architecture/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{
  @override
  Future<UserModel> login(String email, String password) async {
    //api call
    await Future.delayed(Duration(seconds: 1));
    if(email == "test@test.com" && password == "password"){
      return UserModel(id: '1', email: 'test@test.com', name: "Olwethu Mzileni");
    }
    throw InvalidCredentialsException();
  }

  @override
  Future<void> logout() async {
    await Future.delayed(Duration(seconds: 1));
  }

}