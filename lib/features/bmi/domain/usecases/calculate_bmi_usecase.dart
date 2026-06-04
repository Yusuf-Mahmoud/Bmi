import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';
import 'package:nti_ass3/features/bmi/domain/repositories/bmi_repository.dart';

class CalculateBmiUsecase {
  final BmiRepository repository;

  CalculateBmiUsecase({required this.repository});

  Future<BmiResult> execute({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) {
    return repository.calculateBmi(
      weight: weight,
      height: height,
      age: age,
      gender: gender,
    );
  }
}
