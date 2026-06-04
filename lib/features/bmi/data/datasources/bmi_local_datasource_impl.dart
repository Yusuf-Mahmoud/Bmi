import 'dart:math';
import 'package:nti_ass3/features/bmi/data/datasources/bmi_local_datasource.dart';
import 'package:nti_ass3/features/bmi/data/models/bmi_model.dart';

class BmiLocalDataSourceImpl implements BmiLocalDataSource {
  @override
  Future<BmiModel> calculateBmi({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) async {
    // Simulate some processing
    await Future.delayed(const Duration(milliseconds: 100));

    double heightInMeters = height / 100;
    double bmiValue = weight / pow(heightInMeters, 2).toDouble();
    double formattedBmi = double.parse(bmiValue.toStringAsFixed(1));

    String status;
    if (bmiValue < 18.5) {
      status = "Underweight";
    } else if (bmiValue >= 18.5 && bmiValue <= 24.9) {
      status = "Normal";
    } else if (bmiValue >= 25 && bmiValue <= 29.9) {
      status = "Overweight";
    } else {
      status = "Obese";
    }

    double minBmi = 18.5;
    double maxBmi = 24.9;
    double minWeight = (minBmi * pow(heightInMeters, 2)).toDouble();
    double maxWeight = (maxBmi * pow(heightInMeters, 2)).toDouble();

    return BmiModel(
      bmiValue: formattedBmi,
      status: status,
      weight: weight.toInt(),
      height: height,
      age: age,
      gender: gender,
      minHealthyWeight: double.parse(minWeight.toStringAsFixed(1)),
      maxHealthyWeight: double.parse(maxWeight.toStringAsFixed(1)),
    );
  }
}
