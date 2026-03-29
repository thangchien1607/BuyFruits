import 'package:bloc/bloc.dart';
import 'package:thang/Login/Cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState());

  bool _verifyEmail(String email) {
    return email.length >= 12 && email.contains("@gmail.com");
  }

  bool _verifyPassword(String password) {
    return password.length >= 6 &&
        password.contains(RegExp(r'[A-Z]')) &&
        password.contains(RegExp(r'[a-z]')) &&
        password.contains(RegExp(r'\d'));
  }

  void emailChanged() {
    emit(state.copyWith(emailError: ''));
  }

  void passwordChanged() {
    emit(state.copyWith(passwordError: ''));
  }

  void validateEmail(String email) {
    if (email.isEmpty) return;
    
    if (!_verifyEmail(email)) {
      emit(state.copyWith(emailError: 'Vui lòng nhập đúng định dạng email'));
    } else {
      emit(state.copyWith(emailError: ''));
    }
  }

  void validatePassword(String password) {
    if (password.isEmpty) return;

    if (!_verifyPassword(password)) {
      emit(state.copyWith(passwordError: 'Vui lòng nhập mật khẩu có ít nhất 6 kí tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số'));
    } else {
      emit(state.copyWith(passwordError: ''));
    }
  }

  bool canSubmit(String email, String password) {
    return _verifyEmail(email) && _verifyPassword(password);
  }

  void login(String email, String password) async {
    validateEmail(email);
    validatePassword(password);

    if (state.emailError.isNotEmpty || state.passwordError.isNotEmpty) {
      return;
    }

    emit(state.copyWith(isLoading: true)); 
    await Future.delayed(const Duration(seconds: 2)); 

    if (email == "Thang1@gmail.com" && password == "Th12345") {
      emit(state.copyWith(isLoginSuccess: true, isLoading: false));
    } else {
      emit(state.copyWith(isLoginSuccess: false, isLoading: false));
    }
  }
}