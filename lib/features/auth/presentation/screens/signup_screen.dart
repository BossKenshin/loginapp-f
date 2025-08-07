import 'package:flutter/material.dart';
import 'package:loginapp/features/auth/domain/usecases/signup_user.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_user.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool? _isLoading;
  String? message;

  void _signup() async {
    final email = usernameController.text;
    final password = passwordController.text;
    final signupuser = sl<SignupUser>();

    // Assuming signup logic is similar to login for demonstration purposes
    final user = await signupuser(email, password);
    
    setState(() {
      message = user != null
          ? 'Welcome, ${user.username}!'
          : 'Signup failed. Please try again.';
    });
  }


  // @override
  // Widget build(BuildContext context) {
  //    return Scaffold(
  //     appBar: AppBar(title: Text("Signup Page")),
  //     body: Padding(
  //       padding: EdgeInsets.all(16.0),
  //       child: Column(
  //         children: [
  //           CustomTextField(controller: emailController, hintText: 'Email'),
  //           SizedBox(height: 10),
  //           CustomTextField(controller: passwordController, hintText: 'Password', obscureText: true),
  //           SizedBox(height: 20),
  //           CustomButton(text: 'Signup', onPressed: _signup),
  //           SizedBox(height: 20),
  //           if (message != null) Text(message!, style: TextStyle(fontSize: 16)),
  //         ],
  //       ),
  //     ),
  //   );
  // }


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
                  SizedBox(height: 100),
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
                          text: 'Signup',
                          onPressed: _isLoading == true ? null : _signup,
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