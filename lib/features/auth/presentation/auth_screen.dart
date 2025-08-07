import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:robust_auth_flutter/data/datasources/auth_datasource.dart';
import 'package:robust_auth_flutter/domain/usecases/auth_usecases.dart';
import 'package:robust_auth_flutter/features/auth/presentation/auth_bloc.dart';
import 'package:robust_auth_flutter/infrastructure/auth_repository_impl.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(
        loginUseCase: LoginWithEmailAndPassword(
          AuthRepositoryImpl(MockAuthDataSource()),
        ),
        registerUseCase: RegisterWithEmailAndPassword(
          AuthRepositoryImpl(MockAuthDataSource()),
        ),
      ),
      child: const AuthView(),
    );
  }
}

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isLogin = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Autenticação Robusta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              if (!_isLogin)
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nome'),
                  validator: (value) =>
                      value?.isEmpty ?? true ? 'Nome é obrigatório' : null,
                ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email é obrigatório';
                  }
                  if (!value.contains('@')) {
                    return 'Email inválido';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Senha'),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Senha é obrigatória';
                  }
                  if (value.length < 6) {
                    return 'Senha deve ter pelo menos 6 caracteres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  } else if (state is AuthSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Sucesso! Usuário ${state.user.email} autenticado'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  if (state is AuthLoading) {
                    return const CircularProgressIndicator();
                  }
                  return ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        if (_isLogin) {
                          context.read<AuthBloc>().add(LoginEvent(
                                email: _emailController.text,
                                password: _passwordController.text,
                              ));
                        } else {
                          context.read<AuthBloc>().add(RegisterEvent(
                                email: _emailController.text,
                                password: _passwordController.text,
                                name: _nameController.text,
                              ));
                        }
                      }
                    },
                    child: Text(_isLogin ? 'Login' : 'Registrar'),
                  );
                },
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _isLogin = !_isLogin;
                  });
                },
                child: Text(_isLogin
                    ? 'Não tem conta? Registre-se'
                    : 'Já tem conta? Faça login'),
              ),
              // Botões para testar diferentes cenários de erro
              const SizedBox(height: 20),
              const Text('Testar cenários de erro:'),
              Wrap(
                spacing: 8,
                children: [
                  _buildTestButton(context, 'Credenciais vazias', '', ''),
                  _buildTestButton(
                      context, 'Email inválido', 'teste', '123456'),
                  _buildTestButton(
                      context, 'Senha fraca', 'teste@teste.com', '123'),
                  _buildTestButton(context, 'Erro de servidor',
                      'error@server.com', '123456'),
                  _buildTestButton(
                      context, 'Erro de rede', 'network@error.com', '123456'),
                  _buildTestButton(
                      context, 'Email existente', 'exists@email.com', '123456',
                      isLogin: false),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTestButton(
    BuildContext context,
    String label,
    String email,
    String password, {
    bool isLogin = true,
  }) {
    return OutlinedButton(
      onPressed: () {
        _emailController.text = email;
        _passwordController.text = password;
        if (isLogin) {
          context.read<AuthBloc>().add(LoginEvent(
                email: email,
                password: password,
              ));
        } else {
          context.read<AuthBloc>().add(RegisterEvent(
                email: email,
                password: password,
                name: 'Test User',
              ));
        }
      },
      child: Text(label),
    );
  }
}
