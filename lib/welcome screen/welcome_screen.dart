import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/login.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  static const Color primaryTeal = Color(0xFF087F75);
  static const Color backgroundColor = Color(0xFFF5FAF9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202626),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(6),

          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            children: [

              // HEADER

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 20,
                ),

                child: Row(
                  children: [

                    // LOGO

                    Container(
                      height: 28,
                      width: 28,

                      decoration: const BoxDecoration(
                        color: primaryTeal,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Colors.white,
                        size: 17,
                      ),
                    ),

                    const SizedBox(width: 7),

                    const Text(
                      'Revnexa',

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Georgia',
                      ),
                    ),

                    const Spacer(),

                    // SKIP BUTTON

                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      },

                      child: const Text(
                        'Skip',

                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // REVIEW EXAMPLE SECTION

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),

                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F5F3),

                    borderRadius: BorderRadius.circular(22),

                    border: Border.all(
                      color: const Color(0xFFD5DEDB),
                    ),
                  ),

                  child: Column(
                    children: [

                      // GENUINE REVIEW CARD

                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(17),

                          border: Border.all(
                            color: const Color(0xFFDCE3E1),
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            Row(
                              children: [

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 5,
                                  ),

                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDDF4EF),
                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  child: const Row(
                                    children: [

                                      Icon(
                                        Icons.verified_user_outlined,
                                        size: 11,
                                        color: primaryTeal,
                                      ),

                                      SizedBox(width: 4),

                                      Text(
                                        'Potentially Genuine',

                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: primaryTeal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const Spacer(),

                                const Text(
                                  '93%',

                                  style: TextStyle(
                                    fontSize: 10,
                                    color: primaryTeal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 7),

                            const Text(
                              '"ANC blocks train noise well, though '
                              'earcups get warm after 90 minutes of wear."',

                              style: TextStyle(
                                fontSize: 11,
                                height: 1.5,
                                color: Color(0xFF343B39),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 9),

                      // FAKE REVIEW CARD

                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(11),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(17),

                          border: Border.all(
                            color: const Color(0xFFDCE3E1),
                          ),
                        ),

                        child: Row(
                          children: [

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),

                              decoration: BoxDecoration(
                                color: const Color(0xFFFCE1DE),
                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: const Row(
                                children: [

                                  Icon(
                                    Icons.shield_outlined,
                                    size: 11,
                                    color: Colors.red,
                                  ),

                                  SizedBox(width: 4),

                                  Text(
                                    'Potentially Fake',

                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const Spacer(),

                            const Text(
                              '89%',

                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // WELCOME TEXT

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'Spot fake reviews\nbefore you buy',

                      style: TextStyle(
                        fontSize: 23,
                        height: 1.05,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Georgia',
                        color: Color(0xFF17201E),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Paste any product review to inspect AI '
                      'confidence scores and suspicious text patterns '
                      'in seconds.',

                      style: TextStyle(
                        fontSize: 12,
                        height: 1.55,
                        color: Color(0xFF515D59),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // PAGE INDICATORS

                    Row(
                      children: [

                        Container(
                          height: 5,
                          width: 19,

                          decoration: BoxDecoration(
                            color: primaryTeal,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        const SizedBox(width: 4),

                        Container(
                          height: 5,
                          width: 5,

                          decoration: const BoxDecoration(
                            color: Color(0xFFB9C7C3),
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 4),

                        Container(
                          height: 5,
                          width: 5,

                          decoration: const BoxDecoration(
                            color: Color(0xFFB9C7C3),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // BOTTOM BUTTONS

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11),

                child: Column(
                  children: [

                    // GET STARTED BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: 42,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryTeal,
                          foregroundColor: Colors.white,

                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),

                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [

                            Text(
                              'Get Started',

                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 8),

                            Icon(
                              Icons.arrow_forward,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // SIGN IN

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        const Text(
                          'Already have an account?',

                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF515D59),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },

                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.only(left: 5),
                          ),

                          child: const Text(
                            'Sign in',

                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: primaryTeal,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// HOME PAGE

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF8FAF9),

      body: Center(
        child: Text(
          'Revnexa Home Page',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}


