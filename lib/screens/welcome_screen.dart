import 'package:flutter/material.dart';
import 'package:rtg_project2/screens/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4E55E0),
      body: Center(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                textAlign: TextAlign.center,
                "Build healthy habits with us",
                style: TextStyle(
                  fontFamily: 'Obviously',
                  fontSize: 40.0,
                  color: Colors.white,
                ),
              ),
              Image.asset('assets/images/fruit-cartoon-character-orange.png'),
              SizedBox(
                width: 320.0,
                child: ElevatedButton(
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.all(15.0)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                    );
                  },
                  child: Text(
                    'Get started',
                    style: TextStyle(
                      fontFamily: 'Obviously',
                      fontSize: 18.0,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15.0),
              Text(
                "I have an account",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFFFFFFFF),
                  fontFamily: 'ObviouslyDemo',
                  fontWeight: FontWeight.w400,
                  fontSize: 18.0,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 25.0),
              Text(
                textAlign: TextAlign.center,
                "By starting or signing in you agree to our",
                style: TextStyle(color: Colors.white, fontSize: 17.0),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Terms of use",
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xFFFFFFFF),
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
