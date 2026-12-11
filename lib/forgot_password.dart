import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/email_verification.dart';


class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {

  final emailcontroller = TextEditingController();

  final formkey = GlobalKey<FormState>();

  final Color teal = const Color(0xFF006D67);

  @override
  void dispose() {
    emailcontroller.dispose();
    super.dispose();
  }

  void sendResetLink() {

    if (!formkey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Email submitted successfully!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAF8),

      body: SafeArea(
        child: Column(
          children: [

            // APP BAR

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 8,
              ),

              child: Row(
                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(Icons.arrow_back),
                  ),

                  const SizedBox(width: 5),

                  const Text(
                    'Forgot Password',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                    ),
                  ),

                ],
              ),
            ),

            const Divider(height: 1),

            // FORGOT PASSWORD FORM

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),

                child: Form(
                  key: formkey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const SizedBox(height: 18),

                      // ICON

                      Container(
                        height: 45,
                        width: 45,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFD5DDDA),
                          ),
                        ),

                        child: const Icon(
                          Icons.lock_reset,
                          color: Color(0xFF006D67),
                          size: 25,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // HEADING

                      const Text(
                        'Reset your password',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'serif',
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Enter the email linked to your Revnexa account and we will send a password reset link.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 17),

                      // EMAIL LABEL

                      const Text(
                        'Registered Email',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // EMAIL FIELD

                      TextFormField(
                        controller: emailcontroller,

                        keyboardType: TextInputType.emailAddress,

                        decoration: InputDecoration(
                          hintText: 'aarav.mehta@gmail.com',

                          prefixIcon: const Icon(
                            Icons.mail_outline,
                            size: 18,
                          ),

                          filled: true,
                          fillColor: Colors.white,

                          contentPadding: const EdgeInsets.all(14),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xFFD5DDDA),
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: teal,
                            ),
                          ),
                        ),

                        validator: (value) {

                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }

                          if (!RegExp(
                            r'^[^@]+@[^@]+\.[^@]+$',
                          ).hasMatch(value.trim())) {
                            return 'Enter a valid email';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // SEND RESET LINK BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 45,

                        child: ElevatedButton(
                          onPressed: (){
                             Navigator.push(context, MaterialPageRoute(builder: (context)=>EmailVerificationPage(email: '', verificationCode: '',)));           
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),

                          child: const Text(
                            'Send Reset Link',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),

            // SIGN IN

            Padding(
              padding: const EdgeInsets.all(18),

              child: Wrap(
                alignment: WrapAlignment.center,

                children: [

                  const Text(
                    'Remembered your password? ',
                    style: TextStyle(fontSize: 13),
                  ),

                  GestureDetector(
                    onTap: () {

                      Navigator.pop(context);

                    },

                    child: Text(
                      'Sign in',

                      style: TextStyle(
                        color: teal,
                        fontSize: 13,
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
    );
  }
}
