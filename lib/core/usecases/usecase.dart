import 'package:auth_flow_clean_architecture/core/error/failures.dart';
import 'package:dartz/dartz.dart';

abstract class UseCase<Type, Params>{
  Future<Either<Failures,Type>> call(Params params);
}

class NoParams {
  
}