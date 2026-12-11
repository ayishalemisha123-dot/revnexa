import 'package:flutter/material.dart';
import 'package:revnexa_flutter_app/welcome%20screen/welcome_screen.dart';



// SPLASH SCREEN

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
  splashpage()
;    super.initState();
  }
  void splashpage()async{
    await Future.delayed(Duration(milliseconds: 1500));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WelcomePage()));
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202626),

      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(6),

          decoration: BoxDecoration(
            color: const Color(0xFFF5FAF9),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Stack(
            children: [

              // CENTER CONTENT

              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // LOGO

                    Container(
                      height: 73,
                      width: 73,

                      decoration: BoxDecoration(
                        color: const Color(0xFF087F75),
                        borderRadius: BorderRadius.circular(19),
                      ),

                      child: const Icon(
                        Icons.verified_user,
                        color: Colors.white,
                        size: 37,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // APP NAME

                    const Text(
                      'Revnexa',

                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Georgia',
                        color: Color(0xFF111817),
                      ),
                    ),

                    const SizedBox(height: 3),

                    // SUBTITLE

                    const Text(
                      'AI-Powered Review Trust',

                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF626D6B),
                      ),
                    ),
                  ],
                ),
              ),

              // BOTTOM CONTENT

              Positioned(
                left: 0,
                right: 0,
                bottom: 32,

                child: Column(
                  children: [

                    // PROGRESS BAR

                    SizedBox(
                      width: 110,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),

                        child: const LinearProgressIndicator(
                          value: 0.65,
                          minHeight: 4,
                          backgroundColor: Color(0xFFE1E8E6),
                          valueColor: AlwaysStoppedAnimation(
                            Color(0xFF087F75),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // GET STARTED BUTTON

                    OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      },

                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: const BorderSide(
                          color: Color(0xFFD5DEDB),
                        ),

                        backgroundColor: const Color(0xFFF5FAF9),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 7,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),

                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Text(
                            'Get Started',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(width: 9),

                          Icon(
                            Icons.arrow_forward,
                            size: 15,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 11),

                    // VERSION TEXT

                    const Text(
                      'NLP Review Verification • V1.0',

                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF424D4A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),

      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Revnexa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: const Center(
        child: Text(
          'Welcome to Revnexa!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}