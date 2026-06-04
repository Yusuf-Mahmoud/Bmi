import 'package:flutter/material.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';

class CounterBoxWidget extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onAdd;
  final VoidCallback onMinus;
  final Color color;

  const CounterBoxWidget({
    super.key,
    required this.title,
    required this.value,
    required this.onAdd,
    required this.onMinus,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width * 0.4,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: context.width * 0.05,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: context.height * 0.02),
          Text(
            "$value",
            style: TextStyle(
              fontSize: context.width * 0.1,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          SizedBox(height: context.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildRoundButton(Icons.remove, onMinus, color),
              SizedBox(width: context.width * 0.03),
              _buildRoundButton(Icons.add, onAdd, color),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRoundButton(IconData icon, VoidCallback onTap, Color color) {
    return InkWell(
      onTap: onTap,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: color,
        child: Icon(icon, size: 22, color: Colors.white),
      ),
    );
  }
}
