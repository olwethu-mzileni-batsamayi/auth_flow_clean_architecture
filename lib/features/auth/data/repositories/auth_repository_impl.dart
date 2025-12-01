import 'package:auth_flow_clean_architecture/core/error/exceptions.dart';
import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:auth_flow_clean_architecture/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:auth_flow_clean_architecture/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/entities/user_entity.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this.authRemoteDataSource, required this.authLocalDataSource});

  final AuthRemoteDataSource authRemoteDataSource;
  final AuthLocalDataSource authLocalDataSource;


  @override
  Future<Either<Failures, UserEntity?>> getCurrentUser() async {
    try{
      final user = await authLocalDataSource.getCachedUser();
      return Right(user);
    }
    catch(e){
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failures, bool>> isAuthenticated() async {
    try {
      final token = await authLocalDataSource.getCachedToken();
      return Right(token!=null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failures, UserEntity>> login({required String email, required String password}) async {
    try{
      final user = await authRemoteDataSource.login(email, password);
      await authLocalDataSource.cacheToken('token_${user.id}');
      await authLocalDataSource.cacheUser(user);
      return Right(user);
    }
    on InvalidCredentialsException{
      return Left(InvalidCredentialsFailure());
    }
    on ServerException{
      return Left(ServerFailure());
    }
    catch(e){
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failures, void>> logout() async {
    try {
      await authRemoteDataSource.logout();
      await authLocalDataSource.clearToken();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }}