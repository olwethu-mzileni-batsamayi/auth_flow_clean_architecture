import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:auth_flow_clean_architecture/core/usecases/usecase.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/entities/user_entity.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUseCase implements UseCase<UserEntity,LoginParams>{
  LoginUseCase({required this.repository});

  final AuthRepository repository;

  @override
  Future<Either<Failures,UserEntity>> call(params) async{
    return await repository.login(email: params.email, password: params.password);
  }
}

class LoginParams{
  LoginParams({required this.email, required this.password});

  final String email;
  final String password;
}