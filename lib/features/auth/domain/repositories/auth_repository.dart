
//this class is merely a contract - just here to state what can and cannot be done on this repository
import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository{
  Future<Either<Failures,UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failures,void>> logout();

  Future<Either<Failures,UserEntity?>> getCurrentUser();

  Future<Either<Failures,bool>> isAuthenticated();
}