import 'package:equatable/equatable.dart';

abstract class AuthFailure extends Equatable {
  final String message;
  final StackTrace? stackTrace;
  
  const AuthFailure(this.message, [this.stackTrace]);
  
  @override
  List<Object?> get props => [message, stackTrace];
}

// Falhas específicas de autenticação
class InvalidCredentialsFailure extends AuthFailure {
  const InvalidCredentialsFailure([String message = 'Credenciais inválidas'])
      : super(message);
}

class EmailAlreadyInUseFailure extends AuthFailure {
  const EmailAlreadyInUseFailure([String message = 'Email já está em uso'])
      : super(message);
}

class WeakPasswordFailure extends AuthFailure {
  const WeakPasswordFailure([String message = 'Senha muito fraca'])
      : super(message);
}

class InvalidEmailFailure extends AuthFailure {
  const InvalidEmailFailure([String message = 'Email inválido'])
      : super(message);
}

class ServerFailure extends AuthFailure {
  const ServerFailure([String message = 'Erro no servidor'])
      : super(message);
}

class NetworkFailure extends AuthFailure {
  const NetworkFailure([String message = 'Sem conexão com a internet'])
      : super(message);
}

class UnexpectedFailure extends AuthFailure {
  const UnexpectedFailure([String message = 'Erro inesperado'])
      : super(message);
}
