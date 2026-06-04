
import 'dart:math';

Map<String, dynamic> calculateBMI({
  required double weight,
  required double height, 
  required int age,
  required String selectedGender,
}) {
  double heightInMeters = height / 100;
  double bmi = weight / pow(heightInMeters, 2);
  double formattedBmi = double.parse(bmi.toStringAsFixed(1));

  String status;
  if (bmi < 18.5) {
    status = "Underweight";
  } else if (bmi >= 18.5 && bmi <= 24.9) {
    status = "Normal";
  } else if (bmi >= 25 && bmi <= 29.9) {
    status = "Overweight";
  } else {
    status = "Obese";
  }

  double minBmi = 18.5;
  double maxBmi = 24.9;
  double minWeight = minBmi * pow(heightInMeters, 2);
  double maxWeight = maxBmi * pow(heightInMeters, 2);
  
  String formattedMinWeight = minWeight.toStringAsFixed(1);
  String formattedMaxWeight = maxWeight.toStringAsFixed(1);


  return {
    'bmi': formattedBmi,
    'status': status,
    'weight': weight.toInt(),
    'height': height.toInt(),
    'age': age,
    'selectedGender': selectedGender,
    'minWeight': formattedMinWeight,
    'maxWeight': formattedMaxWeight,
  };
}
