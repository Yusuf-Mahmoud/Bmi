import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/features/bmi/domain/entities/bmi_result.dart';
import 'package:nti_ass3/features/bmi/domain/usecases/calculate_bmi_usecase.dart';

part 'bmi_calculator_state.dart';

class BmiCalculatorCubit extends Cubit<BmiCalculatorState> {
  final CalculateBmiUsecase calculateBmiUsecase;

  BmiCalculatorCubit({required this.calculateBmiUsecase})
    : super(BmiCalculatorInitial());

  Future<void> calculateBmi({
    required double weight,
    required double height,
    required int age,
    required String gender,
  }) async {
    emit(BmiCalculatorLoading());
    try {
      final result = await calculateBmiUsecase.execute(
        weight: weight,
        height: height,
        age: age,
        gender: gender,
      );
      emit(BmiCalculatorSuccess(result: result));
    } catch (e) {
      emit(BmiCalculatorError(message: 'Failed to calculate BMI'));
    }
  }
}
