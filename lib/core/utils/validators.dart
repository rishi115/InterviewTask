class Validators {
  static String? validateEmail(String? email) {
    if (email == null || email.trim().isEmpty) {
      return 'Email required';
    }

    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(email.trim())) {
      return 'Invalid email address';
    }

    return null;
  }

  static String? validatePassword(String? pass) {
    if (pass == null || pass.trim().isEmpty) {
      return 'Password required';
    }

    if (pass.length < 6) {
      return 'Password must be at least 6 characters';
    }

    // Optional: add stronger password policy
    // final strongPass = RegExp(r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[a-z]).+$');
    // if (!strongPass.hasMatch(pass)) {
    //   return 'Password must contain upper, lower, and number';
    // }

    return null;
  }

  static String? validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Name required';
    }

    final regex = RegExp(r'^[a-zA-Z\s]+$');
    if (!regex.hasMatch(name.trim())) {
      return 'Name must contain only letters';
    }

    return null;
  }

  static String? validatePhone(String? phone) {
    if (phone == null || phone.trim().isEmpty) {
      return 'Phone number required';
    }

    final regex = RegExp(r'^\d{10}$');
    if (!regex.hasMatch(phone.trim())) {
      return 'Enter a valid 10-digit number';
    }

    return null;
  }
}
