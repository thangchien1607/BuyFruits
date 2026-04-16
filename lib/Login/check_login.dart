class ValidationCubit {
  static bool verifyEmail(String email) {
    return email.length >= 12 && email.contains("@");
  }
  static bool verifyPassword(String password) {
    return password.length >= 6 &&
        password.contains(RegExp(r'[A-Z]')) &&
        password.contains(RegExp(r'[a-z]')) &&
        password.contains(RegExp(r'\d'));
  }
}

// bool _verifyEmail(String email) {
//     return email.length >= 12 && email.contains("@");
//   }

//   bool _verifyPassword(String password) {
//     return password.length >= 6 &&
//         password.contains(RegExp(r'[A-Z]')) &&
//         password.contains(RegExp(r'[a-z]')) &&
//         password.contains(RegExp(r'\d'));
//   }

//   void emailChanged() {
//     emit(state.copyWith(emailError: ''));
//   }

//   void passwordChanged() {
//     emit(state.copyWith(passwordError: ''));
//   }

//   void validateEmail(String email) {
//     if (email.isEmpty) return;
    
//     if (!_verifyEmail(email)) {
//       emit(state.copyWith(emailError: 'Vui lòng nhập đúng định dạng email'));
//     } else {
//       emit(state.copyWith(emailError: ''));
//     }
//   }

//   void validatePassword(String password) {
//     if (password.isEmpty) return;

//     if (!_verifyPassword(password)) {
//       emit(state.copyWith(passwordError: 'Vui lòng nhập mật khẩu có ít nhất 6 kí tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số'));
//     } else {
//       emit(state.copyWith(passwordError: ''));
//     }
//   }

  
//   bool canSubmit(String email, String password) {
//     return _verifyEmail(email) && _verifyPassword(password);
//   }