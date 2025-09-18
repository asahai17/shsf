import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class TextFieldWidget extends StatelessWidget {
  final String label;
  final Function(String) onChanged;

  const TextFieldWidget({
    super.key,
    required this.label,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Obx(() => SizedBox(
      width: 300,
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), // radius 15
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), // same radius when focused
            borderSide: BorderSide(color: controller.selectedColor.value),
          ),
        ),
        onChanged: onChanged,
      ),
    ));
  }
}
