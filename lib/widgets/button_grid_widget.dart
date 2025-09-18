import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../utils/my_functions.dart';

class ButtonGridWidget extends StatelessWidget {
  const ButtonGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Obx(() {
      final items = MyFunctions.generateItems(controller.totalItems.value);
      final perLine = controller.itemsInLine.value;
      final reversed = controller.reverse.value;
      final color = controller.selectedColor.value;

      final displayItems = reversed ? items.reversed.toList() : items;

      return GridView.count(
        shrinkWrap: true,
        crossAxisCount: perLine,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.5,
        children: displayItems
            .map((e) => Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              // ignore: deprecated_member_use
              colors: [color.withOpacity(0.7), color],
            ),
            border: Border.all(color: Colors.black),
          ),
          child: Text(
            e.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ))
            .toList(),
      );
    });
  }
}
