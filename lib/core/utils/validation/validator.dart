
class ValidatorTextField {

  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  
  static final RegExp mobileRegExp = RegExp(
    r'^[0-9]{10,15}$',
  );

  static String? emailValidCheck({String? email}) {
    if (email == null || email.trim().isEmpty) {
      return "Please Enter Email";
    }

    if (!emailRegex.hasMatch(email.trim())) {
      return "Invalid Email";
    }

    return null;
  }

  static String? passwordValidCheck({String? password}) {
    if (password == null || password.trim().isEmpty) {
      return 'Please Enter Password';
    }

    if (password.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  
  static String? confirmPasswordValidCheck({
    String? newPassword,
    String? confirmPassword,
  }) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return "Please confirm your new password";
    }

    if (newPassword == null || newPassword.length < 6) {
      return "Password must be at least 6 characters";
    }

    if (confirmPassword != newPassword) {
      return "Confirm password does not match";
    }

    return null;
  }

 
  static String? validNumberCheck({String? phone}) {
    if (phone == null || phone.trim().isEmpty) {
      return "Please Enter Phone Number";
    }

    if (!mobileRegExp.hasMatch(phone.trim())) {
      return "Invalid Phone Number";
    }

    return null;
  }

  static String? validNameCheck({String? name}) {
    if (name == null || name.trim().isEmpty) {
      return "Please Enter Full Name";
    }

    return null;
  }
}
