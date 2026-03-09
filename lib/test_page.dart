import 'package:flutter/material.dart';
import 'package:focus_timer/widgets/timer_container.dart';

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: OrientationBuilder(
      builder: (context, orientation) {
        final widgets = [
          const Expanded(child: TimerContainer(time: '88',)),
          const Expanded(child: TimerContainer(time: '88')),
        ];
        return orientation == Orientation.portrait
            ? Column(children: widgets)
            : Row(children: widgets);
      },
    )

        // Column(
        //   children: [
        //     Expanded(child:TimerContainer(time: 22) ),
        //       Expanded(child:TimerContainer(time: 22) ),
        //   ],
        // ),
        );
  }
}
