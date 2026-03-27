import 'package:flutter/material.dart';
import 'package:myapp/screens/bottomnavigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BottomNavigation()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFB5F24AD),
      body: Center(
        child: Text(
          "Splash Screen",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
