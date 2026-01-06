




import 'package:bloc_design/feature/auth/presentation/bloc/states/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/login_usecase.dart';
import 'events/login_event.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUsecase loginUsecase;

  LoginBloc(this.loginUsecase) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLogin);
  }

  Future<void> _onLogin(LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(LoginLoading());

    final result = await loginUsecase(event.email, event.password);

    result.fold(
          (failure) => emit(LoginFailure(failure.message)),
          // (user) => emit(LoginSuccess(user.email)),
          (user) => emit(LoginSuccess(user.accessToken)),
    );
  }
}
