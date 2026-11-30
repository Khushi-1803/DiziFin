import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/main_wrapper_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const DiziFinApp());
}

class DiziFinApp extends StatelessWidget {
  const DiziFinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DiziFin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainWrapperScreen(),
    );
  }
}
