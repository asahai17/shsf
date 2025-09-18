import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../utils/my_data.dart';

class DropdownWidget extends StatelessWidget {
  const DropdownWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 4,
      child: Container(
        height: 50,
        width: 300,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        child: Obx(() => DropdownButton<String>(
          value: controller.selectedColorKey.value, // use key string
          items: MyData.colorNames
              .map((c) => DropdownMenuItem(
            value: c,
            child: Text(c),
          ))
              .toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectedColorKey.value = value; // update key
              controller.changeColor(MyData.colorsMap[value]!); // update color
            }
          },
          isExpanded: true,
          underline: const SizedBox(),
        )),
      ),
    );
  }
}
