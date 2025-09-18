import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../utils/my_data.dart';

class AppController extends GetxController {
  /// start with your custom colour
  var selectedColor = Rx<Color>(MyData.colorsMap["Red"]!);

  /// also keep track of which colour name is selected
  var selectedColorKey = "Red".obs;

  var totalItems = 6.obs;
  var itemsInLine = 3.obs;
  var reverse = false.obs;
  var sliderValue = 0.5.obs;

  /// change only the color value
  void changeColor(Color color) {
    selectedColor.value = color;
  }

  /// OR change by name (updates both key + color)
  void changeColorByName(String colorName) {
    if (MyData.colorsMap.containsKey(colorName)) {
      selectedColor.value = MyData.colorsMap[colorName]!;
      selectedColorKey.value = colorName;
    }
  }

  void toggleReverse(bool val) {
    reverse.value = val;
  }

  void updateTotalItems(String val) {
    if (val.isNotEmpty) {
      int parsed = int.tryParse(val) ?? 1;
      if (parsed > 30) {
        Get.snackbar("Error", "Only 30 Items are allowed",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
        parsed = 30;
      }
      totalItems.value = parsed;
    }
  }

  void updateItemsInLine(String val) {
    if (val.isNotEmpty) {
      int parsed = int.tryParse(val) ?? 1;
      if (parsed > 15) {
        Get.snackbar("Error", "Only 15 Lines are allowed",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
        parsed = 15;
      }
      itemsInLine.value = parsed;
    }
  }

  /// map slider to speedFactor
  double get speedFactor {
    if (sliderValue.value < 0.33) return 1.5; // slow
    if (sliderValue.value < 0.66) return 0.8; // smooth
    return 0.4; // fast
  }
}
