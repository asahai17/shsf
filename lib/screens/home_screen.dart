import 'package:flutter/material.dart';
import '../widgets/animated_grid_widget.dart';
import '../widgets/logo_widget.dart';
import '../widgets/dropdown_widget.dart';
import '../widgets/slider_widget.dart';
import '../widgets/textfield_widget.dart';
import '../widgets/switch_widget.dart';
// ignore: unused_import
import '../widgets/button_grid_widget.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF9EFF5),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LogoWidget(),
              const SizedBox(height: 20),
              const DropdownWidget(),
              const SizedBox(height: 20),
              const SliderWidget(),
              const SizedBox(height: 20),
              Column(
                children: [
                  TextFieldWidget(
                    label: "Total Items",
                    onChanged: controller.updateTotalItems,
                  ),
                  const SizedBox(height: 12), // spacing between fields
                  TextFieldWidget(
                    label: "Items in Line",
                    onChanged: controller.updateItemsInLine,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const SwitchWidget(),
              SizedBox(height: 20),
              Obx(() => AnimatedGridWidget(
                totalItems: controller.totalItems.value,
                itemsInLine: controller.itemsInLine.value,
                reverse: controller.reverse.value,
                fillColor: controller.selectedColor.value,
                speedFactor: controller.speedFactor, // ✅ mapped from slider
              )),
            ],
          ),
        ),
      ),
    );
  }
}
