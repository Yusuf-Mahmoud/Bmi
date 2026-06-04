import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';

abstract class BmiRepository {
  Future<BmiResult> calculateBmi({
    required double weight,
    required double height,
    required int age,
    required String gender,
  });
}
