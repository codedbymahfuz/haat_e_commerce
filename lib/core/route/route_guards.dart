import 'package:go_router/go_router.dart';

String? handleFirebaseAuthRedirect(GoRouterState state) {
  final uri = state.uri;

  if (uri.path.startsWith('/__/auth/')) {
    Uri targetUri = uri;

    if (uri.queryParameters.containsKey('link')) {
      final innerLink = uri.queryParameters['link'];
      if (innerLink != null) {
        targetUri = Uri.parse(innerLink);
      }
    }

    final mode = targetUri.queryParameters['mode'];
    final oobCode = targetUri.queryParameters['oobCode'];

    if (mode == 'resetPassword' && oobCode != null) {
      return '/reset-password?mode=$mode&oobCode=$oobCode';
    }
    if (mode == 'verifyEmail' && oobCode != null) {
      return '/verify-email?mode=$mode&oobCode=$oobCode';
    }
  }

  return null;
}
