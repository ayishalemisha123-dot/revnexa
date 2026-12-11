import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/Homepage.dart';
import 'package:revnexa_flutter_app/forgot_password.dart';
import 'register.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  

  bool passwordVisible = false;

  final formKey = GlobalKey<FormState>();

  final Color teal = const Color(0xFF006D67);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 430),
              padding: const EdgeInsets.all(24),

              child: Form(
                key: formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // LOGO AND APP NAME

                    Row(
                      children: [

                        CircleAvatar(
                          radius: 23,
                          backgroundColor: teal,
                          child: const Icon(
                            Icons.verified_user_outlined,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),

                        const SizedBox(width: 10),

                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              'Revnexa',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              'Review Trust AI',
                              style: TextStyle(fontSize: 12),
                            ),

                          ],
                        ),

                      ],
                    ),

                    const SizedBox(height: 180),

                    // WELCOME TEXT

                    const Text(
                      'Welcome back',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Sign in to access your review analyses and saved history.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // EMAIL

                    const Text(
                      'Email',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    TextFormField(
                      controller: emailController,

                      keyboardType: TextInputType.emailAddress,

                      decoration: InputDecoration(
                        hintText: 'Enter your email',

                        prefixIcon: const Icon(Icons.mail_outline),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),

                        contentPadding: const EdgeInsets.all(15),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }

                        if (!value.contains('@') ||
                            !value.contains('.')) {
                          return 'Please enter a valid email';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // PASSWORD

                    const Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    TextFormField(
                      controller: passwordController,

                      obscureText: !passwordVisible,

                      decoration: InputDecoration(
                        hintText: 'Enter your password',

                        prefixIcon: const Icon(Icons.lock_outline),

                        suffixIcon: IconButton(
                          icon: Icon(
                            passwordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),

                          onPressed: () {
                            setState(() {
                              passwordVisible = !passwordVisible;
                            });
                          },
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),

                        contentPadding: const EdgeInsets.all(15),
                      ),

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 8),

                    // FORGOT PASSWORD

                    Align(
  alignment: Alignment.centerRight,

  child: TextButton(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ForgotPasswordPage(),
        ),
      );
    },

    child: const Text('Forgot password?'),
  ),
),
                    const SizedBox(height: 10),

                    // SIGN IN BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: 52,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),

                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                          // if (formKey.currentState!.validate()) {
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     const SnackBar(
                          //       content: Text('Login successful validation'),
                          //     ),
                          //   );
                          // }
                        },

                        child: const Text(
                          'Sign In',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 150),

                    // REGISTER NAVIGATION

                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [

                          const Text(
                            'New to Revnexa? ',
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RegisterPage(),
                                ),
                              );
                            },

                            child: Text(
                              'Create account',
                              style: TextStyle(
                                color: teal,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}