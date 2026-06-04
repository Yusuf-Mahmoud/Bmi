import 'package:nti_ass3/features/bmi/data/models/bmi_model.dart';

abstract class BmiLocalDataSource {
  Future<BmiModel> calculateBmi({
    required double weight,
    required double height,
    required int age,
    required String gender,
  });
}
