import 'package:flutter/material.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_user.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_text_button.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  String? message;
  bool? _isLoading;


  @override
void initState() {
  super.initState();
  _isLoading = false;
}


void _login() async {
  final username = usernameController.text;
  final password = passwordController.text;
  final loginUser = sl<LoginUser>();

  if (username.isEmpty || password.isEmpty) {
    setState(() {
      message = 'Please complete your credentials';
    });
    return;
  }

  setState(() {
    _isLoading = true;
    message = null;
  });

  final user = await loginUser(username, password);

  if (user != null) {
    setState(() {
      _isLoading = false;
    });
    Navigator.pushReplacementNamed(context, '/homepage');
  } else {
    setState(() {
      _isLoading = false;
      message = 'Login failed. Invalid Credentials.';
    });
  }
}


  void _signup() {
    Navigator.pushNamed(context, '/signup');
  }


@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Color(0xFF09122C),
    body: Stack(
      children: [
        Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "S I S",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 40),
                  Container(
                    height: 480,
                    width: 300,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(16, 255, 255, 255),
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 80),
                        CustomTextField(
                          controller: usernameController,
                          hintText: 'Username',
                        ),
                        SizedBox(height: 10),
                        CustomTextField(
                          controller: passwordController,
                          hintText: 'Password',
                          obscureText: true,
                        ),
                        SizedBox(height: 20),
                        CustomButton(
                          text: 'Login',
                          onPressed: _isLoading == true ? null : _login,
                        ),
                        CustomTextButton(
                          label: 'Sync Device',
                          onPressed: _signup,
                        ),
                        if (message != null) ...[
                          SizedBox(height: 20),
                          Text(
                            message!,
                            style: TextStyle(
                              fontSize: 16,
                              color: const Color.fromARGB(255, 222, 55, 55),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Full-screen loading spinner overlay
        if (_isLoading == true)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    ),
  );

  }
}
