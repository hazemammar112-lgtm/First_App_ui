import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/onbordingscrean.dart';

class splash_Screen extends StatefulWidget {
  const splash_Screen({super.key});

  @override
  State<splash_Screen> createState() => _splash_ScreenState();
}

class _splash_ScreenState extends State<splash_Screen> {
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onbordingscrean()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 100,

      decoration: BoxDecoration(
        color: Color(0xff53B175),
        image: DecorationImage(image: Image.asset("assets/Group 1.png").image),
      ),
    );
  }
}




