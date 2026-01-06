import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/errors/server_exception.dart';
import '../../domain/repositories/auth_repositories.dart';
import '../datasources/auth_remote_datasources.dart';








class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final result = await remote.login(email, password);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return Left(UnknownFailure("An unexpected error occurred"));
    }
  }

  @override
  Future<Either<Failure, User>> register(String email, String password) async {
    try {
      final result = await remote.register(email, password);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return Left(UnknownFailure("An unexpected error occurred"));
    }
  }
}







// class AuthRepositoryImpl implements AuthRepository {
//   final AuthRemoteDataSource remote;
//
//   AuthRepositoryImpl(this.remote);
//
//   @override
//   Future<Either<Failure, User>> login(String email, String password) async {
//     try {
//       final result = await remote.login(email, password);
//       return Right(result);
//     } on ServerException catch (e) {
//       return Left(ServerFailure(e.message));
//     } catch (_) {
//       return Left(UnknownFailure("An unexpected error occurred"));
//     }
//   }
//
//
//   @override
//   Future<Either<Failure, User>> register(String email, String password) async {
//     try {
//       final result = await remote.register(email, password);
//       return Right(result);
//     } on ServerException catch (e) {
//       return Left(ServerFailure(e.message));
//     } catch (_) {
//       return Left(UnknownFailure("An unexpected error occurred"));
//     }
//   }
// }
