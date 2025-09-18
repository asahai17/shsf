import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return SizedBox(
      width: 300, // fixed width
      child: Obx(() => Slider(
        value: controller.sliderValue.value,
        min: 0,
        max: 1,
        divisions: 2, // 3 steps (0, 0.5, 1)
        label: controller.sliderValue.value < 0.33
            ? "Slow"
            : controller.sliderValue.value < 0.66
            ? "Smooth"
            : "Fast",
        onChanged: (val) => controller.sliderValue.value = val,
      )),
    );
  }
}
