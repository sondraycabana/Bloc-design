import 'package:bloc_design/feature/auth/presentation/bloc/states/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/register_usecases.dart';
import 'events/register_event.dart';


class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUsecase registerUsecase;

  RegisterBloc(this.registerUsecase) : super(RegisterInitial()) {
    on<RegisterSubmitted>(_onRegister);
  }

  Future<void> _onRegister(
      RegisterSubmitted event,
      Emitter<RegisterState> emit,
      ) async {
    emit(RegisterLoading());

    final result = await registerUsecase(event.email, event.password);

    result.fold(
          (failure) => emit(RegisterFailure(failure.message)),
          // (user) => emit(RegisterSuccess(user.email)),
          (user) => emit(RegisterSuccess(user.accessToken)),
    );
  }
}
