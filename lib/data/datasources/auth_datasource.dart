import 'package:robust_auth_flutter/domain/entities/user.dart';
import 'package:robust_auth_flutter/domain/failures/auth_failures.dart';
import 'package:dartz/dartz.dart';

abstract class AuthDataSource {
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

// Implementação simulada que força diferentes tipos de erros
class MockAuthDataSource implements AuthDataSource {
  @override
  Future<Either<AuthFailure, User>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simula latência
    
    // Simula diferentes cenários de erro
    if (email.isEmpty || password.isEmpty) {
      return left(const InvalidCredentialsFailure());
    }
    
    if (!email.contains('@')) {
      return left(const InvalidEmailFailure());
    }
    
    if (password.length < 6) {
      return left(const WeakPasswordFailure());
    }
    
    if (email == 'error@server.com') {
      return left(const ServerFailure('Falha na conexão com o banco de dados'));
    }
    
    if (email == 'network@error.com') {
      return left(const NetworkFailure());
    }
    
    // Sucesso
    return right(User(
      id: 'mock-user-id',
      email: email,
      name: 'Mock User',
      createdAt: DateTime.now(),
    ));
  }

  @override
  Future<Either<AuthFailure, User>> registerWithEmailAndPassword({
    required String email,
    required String password,
    String? name,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (email == 'exists@email.com') {
      return left(const EmailAlreadyInUseFailure());
    }
    
    if (password.length < 6) {
      return left(const WeakPasswordFailure('A senha deve ter pelo menos 6 caracteres'));
    }
    
    if (!email.contains('@')) {
      return left(const InvalidEmailFailure('Formato de email inválido'));
    }
    
    return right(User(
      id: 'new-user-id',
      email: email,
      name: name,
      createdAt: DateTime.now(),
    ));
  }
}
