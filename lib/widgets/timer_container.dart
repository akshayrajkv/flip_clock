import 'package:flutter/material.dart';

class TimerContainer extends StatelessWidget {
  final String time;

  const TimerContainer({super.key, required this.time});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    return LayoutBuilder(
      builder: (context, constraints) {

        final height = constraints.maxHeight;

        final fontSize = orientation == Orientation.portrait
            ? height * 0.6
            : height * 0.5;

        return Container(
          margin: EdgeInsets.symmetric(
            horizontal: orientation == Orientation.portrait
                ? size.width * 0.05
                : size.width * 0.02,
            vertical: orientation == Orientation.portrait
                ? size.height * 0.02
                : size.height * 0.01,
          ),
          decoration: BoxDecoration(
            color: const Color.fromARGB(41, 7, 120, 207),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: FittedBox(
              child: Text(
                time,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}