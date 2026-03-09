import 'package:flutter/material.dart';
import 'package:focus_timer/app_const.dart';
import 'package:focus_timer/viewmodel.dart';
import 'package:focus_timer/widgets/set_time_dialoge.dart';
import 'package:focus_timer/widgets/timer_container.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController hhController = TextEditingController();
  TextEditingController ssController = TextEditingController();
  TextEditingController mmController = TextEditingController();

  @override
  void dispose() {
    hhController.dispose();
    ssController.dispose();
    mmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<Timerviewmodel>();

    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    final width = size.width;
    final height = size.height;

    final iconSize =
        orientation == Orientation.portrait ? width * 0.08 : height * 0.08;

    final gap =
        orientation == Orientation.portrait ? width * 0.10 : width * 0.04;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.black,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background_image.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              /// APP BAR
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: orientation == Orientation.portrait
                      ? height * 0.08
                      : height * 0.12,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        'Focus TMR',
                        style: AppConst.textstyle1,
                      ),
                      Positioned(
                        right: width * 0.05,
                        child: InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.settings,
                            color: Colors.grey,
                            size: iconSize,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// TIMER AREA
              Positioned(
                top: orientation == Orientation.portrait
                    ? height * 0.1
                    : height * 0.15,
                left: 0,
                right: 0,
                bottom: orientation == Orientation.portrait
                    ? height * 0.12
                    : height * 0.18,
                child: OrientationBuilder(
                  builder: (context, orientation) {
                    final widgets = [
                      if (timer.hours != 0)
                        Expanded(
                          child: TimerContainer(
                            time: timer.formatedHours,
                          ),
                        ),
                      Expanded(
                        child: TimerContainer(
                          time: timer.formatedMinutes,
                        ),
                      ),
                      Expanded(
                        child: TimerContainer(
                          time: timer.formatedSeconds,
                        ),
                      ),
                    ];

                    return orientation == Orientation.portrait
                        ? Column(children: widgets)
                        : Row(children: widgets);
                  },
                ),
              ),

              /// BOTTOM CONTROLS
              Positioned(
                bottom: orientation == Orientation.portrait
                    ? height * 0.05
                    : height * 0.04,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// PLAY / PAUSE
                    InkWell(
                      onTap: () {
                        if (timer.isRunning) {
                          timer.pauseTimer();
                        } else {
                          timer.startTimer();
                        }
                      },
                      child: Icon(
                        timer.isRunning ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: iconSize,
                      ),
                    ),

                    SizedBox(width: gap),

                    /// RESET
                    InkWell(
                      onTap: () {
                        timer.resetTimer();
                      },
                      child: Icon(
                        Icons.restart_alt,
                        color: Colors.white,
                        size: iconSize,
                      ),
                    ),

                    SizedBox(width: gap),

                    /// SET TIME
                    InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return SetTimeDialog(
                              onSet: (h, m, s) {
                                timer.setTime(
                                  hours: h,
                                  minutes: m,
                                  seconds: s,
                                );
                              },
                            );
                          },
                        );
                      },
                      child: Icon(
                        Icons.menu,
                        color: Colors.white,
                        size: iconSize,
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
