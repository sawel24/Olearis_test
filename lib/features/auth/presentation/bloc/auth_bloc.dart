import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:olearis_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:olearis_test/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(LoginSubmitted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(Duration(seconds: 1));
    emit(AuthSuccess());
  }
}
