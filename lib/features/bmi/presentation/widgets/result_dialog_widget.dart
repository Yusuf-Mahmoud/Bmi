import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';
import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';

class ResultDialogWidget extends StatelessWidget {
  final BmiResult result;

  const ResultDialogWidget({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 10,
            spreadRadius: 1,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Your BMI:",
            style: TextStyle(
              fontSize: context.width * 0.05,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: context.height * 0.01),
          Text(
            result.bmiValue.toString(),
            style: TextStyle(
              fontSize: context.width * 0.1,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: ColorsManager.primaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              result.status,
              style: TextStyle(
                color: Colors.white,
                fontSize: context.width * 0.05,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: context.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _infoItem("${result.weight} kg", "Weight"),
              _infoItem("${result.height.toInt()} cm", "Height"),
              _infoItem("${result.age}", "Age"),
              _infoItem(result.gender, "Gender"),
            ],
          ),
          SizedBox(height: context.height * 0.02),
          Text(
            "Healthy weight for the height:",
            style: TextStyle(
              fontSize: context.width * 0.05,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: context.height * 0.01),
          Text(
            "${result.minHealthyWeight} kg - ${result.maxHealthyWeight} kg",
            style: TextStyle(
              fontSize: context.width * 0.05,
              fontWeight: FontWeight.bold,
              color: ColorsManager.primaryColor,
            ),
          ),
          SizedBox(height: context.height * 0.03),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.primaryColor,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Close",
                style: TextStyle(
                  fontSize: context.width * 0.05,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _infoItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: ColorsManager.primaryColor,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }
}
