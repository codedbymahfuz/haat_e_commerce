import 'package:external_app_launcher/external_app_launcher.dart';

class AppLauncherHelper {

static Future<void> openGmail() async {
  await LaunchApp.openApp(
    androidPackageName: 'com.google.android.gm',
    iosUrlScheme: 'googlegmail://',              
    openStore: true,                             
  );
}
}