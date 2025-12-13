import 'package:flutter/material.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';
import 'View/SplashScreen/welcome_view.dart';

void main() {
  // 1. **REQUIRED** to call native/platform code before runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Set the WebView platform implementation
  // This is now safe because the Flutter engine is initialized.
  WebViewPlatform.instance = AndroidWebViewPlatform();

  // 3. Run the app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adbhut',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const WelcomeSplashScreen(),

    );
  }
}
