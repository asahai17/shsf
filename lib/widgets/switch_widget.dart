import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class SwitchWidget extends StatelessWidget {
  const SwitchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Obx(() => Flexible(
      child: SizedBox(
        width: 300,
        child: Padding(
          padding: const EdgeInsets.only(right: 8.0, left: 8.0, top: 0.0, bottom: 0.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Reverse",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              Switch(
                value: controller.reverse.value,
                activeThumbColor: controller.selectedColor.value,
                onChanged: controller.toggleReverse,
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
