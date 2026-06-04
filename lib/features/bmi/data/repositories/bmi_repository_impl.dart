import 'package:nti_ass3/features/bmi/data/datasources/bmi_local_datasource.dart';
import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';
import 'package:nti_ass3/features/bmi/domain/repositories/bmi_repository.dart';

class BmiRepositoryImpl implements BmiRepository {
  final BmiLocalDataSource localDataSource;

  BmiRepositoryImpl({required this.localDataSource});

  @override
  Future<BmiResult> calculateBmi({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) async {
    return await localDataSource.calculateBmi(
      weight: weight,
      height: height,
      age: age,
      gender: gender,
    );
  }
}
