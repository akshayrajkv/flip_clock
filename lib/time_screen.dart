import 'package:flutter/material.dart';

class TimeScreen extends StatefulWidget {
  const TimeScreen({super.key});

  @override
  State<TimeScreen> createState() => _TimeScreenState();
}

class _TimeScreenState extends State<TimeScreen> {
  @override
  Widget build(BuildContext context) {
    return const  Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
          const   Positioned.fill(child:Image(image: AssetImage('assets/images/background_image.jpg',
            ),
            fit:BoxFit.cover,)),
          
          ],
        ),
      ),
    );
  }
}