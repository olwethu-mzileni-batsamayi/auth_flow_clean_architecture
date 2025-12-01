import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:auth_flow_clean_architecture/core/usecases/usecase.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/entities/user_entity.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class GetCurrentUserUseCase implements UseCase<UserEntity?,NoParams>{
  GetCurrentUserUseCase({required this.repository});

  final AuthRepository repository;

  @override
  Future<Either<Failures,UserEntity?>> call(NoParams params) async{
    return await repository.getCurrentUser();
  }
}