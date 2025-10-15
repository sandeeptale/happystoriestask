import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/auth_repository.dart';
import '../../core/api_error.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repo;
  AuthBloc(this.repo) : super(const AuthState.unknown()) {
    on<AuthCheckRequested>(_onCheck);
    on<AuthLoginSubmitted>(_onLogin);
    on<AuthLogoutRequested>(_onLogout);
  }

  Future<void> _onCheck(AuthCheckRequested event, Emitter<AuthState> emit) async {
    final logged = await repo.isLoggedIn();
    emit(logged ? const AuthState.authenticated() : const AuthState.unauthenticated());
  }

  Future<void> _onLogin(AuthLoginSubmitted event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      await repo.login(event.email, event.password);
      emit(const AuthState.authenticated());
    } catch (e) {
      final msg = extractApiMessage(e);
      emit(AuthState.failure(msg));
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> _onLogout(AuthLogoutRequested event, Emitter<AuthState> emit) async {
    await repo.logout();
    emit(const AuthState.unauthenticated());
  }
}
