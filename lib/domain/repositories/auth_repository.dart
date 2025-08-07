import 'package:dartz/dartz.dart';
import 'package:robust_auth_flutter/domain/entities/user.dart';
import 'package:robust_auth_flutter/domain/failures/auth_failures.dart';

abstract class AuthRepository {
  Future<Either<AuthFailure, User>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<AuthFailure, User>> registerWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  });
}
