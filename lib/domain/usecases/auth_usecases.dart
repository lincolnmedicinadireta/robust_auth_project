import 'package:dartz/dartz.dart';
import 'package:robust_auth_flutter/domain/entities/user.dart';
import 'package:robust_auth_flutter/domain/failures/auth_failures.dart';
import 'package:robust_auth_flutter/domain/repositories/auth_repository.dart';

class LoginWithEmailAndPassword {
  final AuthRepository repository;

  LoginWithEmailAndPassword(this.repository);

  Future<Either<AuthFailure, User>> call({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      return left(const InvalidCredentialsFailure('Email e senha são obrigatórios'));
    }
    
    return repository.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}

class RegisterWithEmailAndPassword {
  final AuthRepository repository;

  RegisterWithEmailAndPassword(this.repository);

  Future<Either<AuthFailure, User>> call({
    required String email,
    required String password,
    String? name,
  }) async {
    if (password.length < 6) {
      return left(const WeakPasswordFailure('A senha deve ter pelo menos 6 caracteres'));
    }
    
    return repository.registerWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
    );
  }
}
