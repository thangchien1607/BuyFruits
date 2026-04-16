abstract class LoginState {}
  class LoginInit extends LoginState {}
  class LoginLoading extends LoginState {}
  class LoginSuccess extends LoginState {}
  class LoginError extends LoginState {
    final String errorMessage;
    LoginError({required this.errorMessage});
  }
