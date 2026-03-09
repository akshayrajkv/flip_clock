import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SetTimeTextfiled extends StatelessWidget {
  final TextEditingController hhController;
  final String hinttext;
  const SetTimeTextfiled({
    super.key,
    required this.hhController,
    required this.hinttext,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: TextField(
      keyboardType: TextInputType.number,
      maxLength: 2,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      cursorColor: Colors.white,
      style: const TextStyle(
        color: Colors.white,
      ),
      decoration: InputDecoration(
        hintText: hinttext,
        hintStyle: const TextStyle(color: Colors.white),
      ),
      controller: hhController,
    ));
  }
}
