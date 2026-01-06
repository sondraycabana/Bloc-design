abstract class RegisterState {}

class RegisterInitial extends RegisterState {}
class RegisterLoading extends RegisterState {}
class RegisterSuccess extends RegisterState {
  final String email;
  RegisterSuccess(this.email);
}
class RegisterFailure extends RegisterState {
  final String message;
  RegisterFailure(this.message);
}
