part of 'auth_bloc.dart';

class AuthState extends Equatable {
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;

  const AuthState._({
    required this.isLoading,
    required this.isAuthenticated,
    this.error,
  });

  const AuthState.unknown() : this._(isLoading: false, isAuthenticated: false);
  const AuthState.loading() : this._(isLoading: true, isAuthenticated: false);
  const AuthState.authenticated() : this._(isLoading: false, isAuthenticated: true);
  const AuthState.unauthenticated() : this._(isLoading: false, isAuthenticated: false);
  const AuthState.failure(String msg) : this._(isLoading: false, isAuthenticated: false, error: msg);

  @override
  List<Object?> get props => [isLoading, isAuthenticated, error];
}
