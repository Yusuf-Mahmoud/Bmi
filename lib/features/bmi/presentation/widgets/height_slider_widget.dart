import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';

class HeightSliderWidget extends StatelessWidget {
  final double height;
  final Function(double) onHeightChanged;

  const HeightSliderWidget({
    super.key,
    required this.height,
    required this.onHeightChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorsManager.secondaryColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            "Height",
            style: TextStyle(
              fontSize: context.width * 0.05,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: context.height * 0.02),
          Text(
            "${height.toInt()} cm",
            style: TextStyle(
              fontSize: context.width * 0.1,
              fontWeight: FontWeight.w700,
              color: ColorsManager.secondaryColor,
            ),
          ),
          Slider(
            value: height,
            min: 100,
            max: 220,
            activeColor: ColorsManager.secondaryColor,
            inactiveColor: Colors.grey,
            onChanged: onHeightChanged,
          ),
        ],
      ),
    );
  }
}
