// import 'package:flutter/material.dart';
// import 'package:focus_timer/widgets/set_time_textfiled.dart';

// class SetTimeDialoge extends StatelessWidget {
//   final TextEditingController hhController;
//   final TextEditingController mmController;
//   final TextEditingController ssController;
//   final VoidCallback onTap;
  
//   const SetTimeDialoge({super.key,
//     required this. hhController,
//     required this. mmController,
//     required this. ssController,
//     required this. onTap,});

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//         backgroundColor: const Color.fromARGB(45, 252, 249, 249),
//         content: SizedBox(
//           height: 150,
//           child: Column( 
//             children: [
//               Row(
//                 children: [
//                   // setTimeTextfiled(hhController, 'HH'),
//                   SetTimeTextfiled(
//                       hhController: hhController, hinttext: 'HH'),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   const Text(
//                     ':',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   SetTimeTextfiled(
//                     hhController: mmController,
//                     hinttext: 'MM',
//                   ),
//                   //setTimeTextfiled(mmController, 'MM'),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   const Text(
//                     ':',
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   SetTimeTextfiled(
//                       hhController: ssController, hinttext: 'SS')
//                 ],
//               ),
//               const SizedBox(
//                 height: 30,
//               ),
//               ElevatedButton(
//                   onPressed: onTap,
//                   child: const Text(
//                     'Set',
//                     style: TextStyle(
//                         fontSize: 20, fontWeight: FontWeight.bold),
//                   ))
//             ],
//           ),
//         ));
//   }
// }


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SetTimeDialog extends StatefulWidget {
  final Function(int h, int m, int s) onSet;

  const SetTimeDialog({super.key, required this.onSet});

  @override
  State<SetTimeDialog> createState() => _SetTimeDialogState();
}

class _SetTimeDialogState extends State<SetTimeDialog> {
  int hours = 0;
  int minutes = 0;
  int seconds = 0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.black87,
      content: SizedBox(
        height: 150,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            // HOURS
            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                onSelectedItemChanged: (value) {
                  hours = value;
                },
                children: List.generate(
                  24,
                  (index) => Center(
                    child: Text(
                      index.toString().padLeft(2, '0'),
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),

            // MINUTES
            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                onSelectedItemChanged: (value) {
                  minutes = value;
                },
                children: List.generate(
                  60,
                  (index) => Center(
                    child: Text(
                      index.toString().padLeft(2, '0'),
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),

            // SECONDS
            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                onSelectedItemChanged: (value) {
                  seconds = value;
                },
                children: List.generate(
                  60,
                  (index) => Center(
                    child: Text(
                      index.toString().padLeft(2, '0'),
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      actions: [
        Center(
          child: ElevatedButton(
            onPressed: () {
              widget.onSet(hours, minutes, seconds);
              Navigator.pop(context);
            },
            child: const Icon(Icons.check,color: Color.fromARGB(255, 2, 54, 96),),
          ),
        )
      ],
    );
  }
}
