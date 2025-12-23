import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';

class GenderSelection extends StatelessWidget {
  final String gender;
  final String imagePath;
  final Function() onTap;
  final bool isSelected;
  final Color unselectedColor;

  const GenderSelection({
    super.key,
    required this.gender,
    required this.imagePath,
    required this.onTap,
    required this.isSelected,
    required this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.primarycolor.withOpacity(0.20)
              : unselectedColor.withOpacity(0.10),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? ColorsManager.primarycolor : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              gender,
              style: TextStyle(
                fontSize: context.width * 0.06,
                fontWeight: FontWeight.w700,
                color: isSelected ? ColorsManager.primarycolor : Colors.black87,
              ),
            ),
            Image.asset(
              imagePath,
              width: context.width * 0.15,
              height: context.height * 0.15,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
