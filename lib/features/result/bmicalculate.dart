import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';

class ResultDialog extends StatelessWidget {
  final Map<String, dynamic> result;

  const ResultDialog({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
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
            result['bmi'].toString(),
            style: TextStyle(
              fontSize: context.width * 0.1,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: ColorsManager.primarycolor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              result['status'],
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
              _infoItem("${result['weight']} kg", "Weight"),
              _infoItem("${result['height']} cm", "Height"),
              _infoItem("${result['age']}", "Age"),
              _infoItem((result['selectedGender'] ?? "").toString(), "Gender"),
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
            "${result['minWeight']} kg - ${result['maxWeight']} kg",
            style: TextStyle(
              fontSize: context.width * 0.05,
              fontWeight: FontWeight.bold,
              color: ColorsManager.primarycolor,
            ),
          ),

          SizedBox(height: context.height * 0.03),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.primarycolor,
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
            color: ColorsManager.primarycolor,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }
}
