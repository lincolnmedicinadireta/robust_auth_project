import 'package:dartz/dartz.dart';
import 'package:robust_auth_flutter/data/datasources/auth_datasource.dart';
import 'package:robust_auth_flutter/domain/entities/user.dart';
import 'package:robust_auth_flutter/domain/failures/auth_failures.dart';
import 'package:robust_auth_flutter/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<Either<AuthFailure, User>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final result = await dataSource.loginWithEmailAndPassword(
        email: email,
        password: password,
      );

      return result;
    } catch (e, stackTrace) {
      return left(
          UnexpectedFailure('Ocorreu um erro inesperado: ${e.toString()}'));
    }
  }

  @override
  Future<Either<AuthFailure, User>> registerWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final result = await dataSource.registerWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );

      return result.fold(
        (failure) => left(failure),
        (user) => right(user),
      );
    } catch (e, stackTrace) {
      return left(
          UnexpectedFailure('Ocorreu um erro inesperado: ${e.toString()}'));
    }
  }
}
