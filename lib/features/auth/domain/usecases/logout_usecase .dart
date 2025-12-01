import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:auth_flow_clean_architecture/core/usecases/usecase.dart';
import 'package:auth_flow_clean_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class LogoutUseCase implements UseCase<void,NoParams>{
  LogoutUseCase({required this.repository});

  final AuthRepository repository;

  @override
  Future<Either<Failures,void>> call(NoParams params) async{
    return await repository.logout();
  }
}