import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthExceptionHandler {
  static String getMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'The email address is not valid. Please check and try again.';

      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';

      case 'user-not-found':
        return 'No account found with this email. Please sign up first.';

      case 'wrong-password':
        return 'Incorrect password. Please try again.';

      case 'email-already-in-use':
        return 'An account already exists with this email. Try logging in instead.';

      case 'invalid-credential':
        return 'Invalid email or password. Please try again.';

      case 'weak-password':
        return 'This password is too weak. Use at least 6 characters with a mix of letters and numbers.';

      case 'operation-not-allowed':
        return 'This sign-in method is currently disabled. Please contact the admin.';

      case 'too-many-requests':
        return 'Too many failed attempts. Please wait a moment and try again.';

      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method (e.g. Google/Facebook).';

      case 'requires-recent-login':
        return 'Please log in again to perform this action, for security reasons.';

      case 'credential-already-in-use':
        return 'This credential is already linked to another account.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection and try again.';

      case 'user-token-expired':
        return 'Your session has expired. Please log in again.';

      case 'invalid-phone-number':
        return 'The phone number is not valid. Please include the country code and try again.';

      case 'invalid-verification-code':
        return 'The OTP code you entered is incorrect. Please try again.';

      case 'invalid-verification-id':
        return 'This verification session is no longer valid. Please request a new OTP.';

      case 'session-expired':
        return 'The OTP code has expired. Please request a new one.';

      case 'quota-exceeded':
        return 'SMS sending limit reached for now. Please try again later.';

      case 'captcha-check-failed':
        return 'reCAPTCHA verification failed. Please try again.';

      case 'missing-phone-number':
        return 'Please enter a phone number to continue.';

      case 'popup-closed-by-user':
        return 'The sign-in window was closed before completing. Please try again.';

      case 'cancelled-popup-request':
      case 'popup-blocked':
        return 'The sign-in popup was blocked or cancelled. Please check your browser settings.';

      case 'user-cancelled':
        return 'The sign-in process was cancelled.';

      default:
        return 'Something went wrong (${e.code}). Please try again.';
    }
  }
}