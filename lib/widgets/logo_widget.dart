import 'package:flutter/material.dart';
import '../utils/my_data.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20), // radius 30
      ),
      elevation: 4, // optional shadow
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20), // same radius to clip the image
        child: Image.network(
          MyData.imageUrl,
          height: 100,
          width: 300, // optional: control width
          fit: BoxFit.cover, // make sure the image fits nicely
        ),
      ),
    );
  }
}
