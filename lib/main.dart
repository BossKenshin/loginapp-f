import 'package:flutter/material.dart';
import 'package:loginapp/features/auth/presentation/screens/home_page.dart';
import 'injection_container.dart' as di;
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/signup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(MyApp());
  
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  title: 'Login App',
  initialRoute: '/',
  routes: {
    '/': (context) => LoginScreen(),
    '/signup': (context) => SignupScreen(), 
    '/homepage': (context) =>HomePage()// ✅ this is required
  },
);

  }
}
