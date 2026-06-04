import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';

class BmiModel extends BmiResult {
  BmiModel({
    required super.bmiValue,
    required super.status,
    required super.weight,
    required super.height,
    required super.age,
    required super.gender,
    required super.minHealthyWeight,
    required super.maxHealthyWeight,
  });

  factory BmiModel.fromJson(Map<String, dynamic> json) {
    return BmiModel(
      bmiValue: json['bmiValue'] as double,
      status: json['status'] as String,
      weight: json['weight'] as int,
      height: json['height'] as double,
      age: json['age'] as int,
      gender: json['gender'] as String,
      minHealthyWeight: json['minHealthyWeight'] as double,
      maxHealthyWeight: json['maxHealthyWeight'] as double,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bmiValue': bmiValue,
      'status': status,
      'weight': weight,
      'height': height,
      'age': age,
      'gender': gender,
      'minHealthyWeight': minHealthyWeight,
      'maxHealthyWeight': maxHealthyWeight,
    };
  }
}
