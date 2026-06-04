part of 'bmi_calculator_cubit.dart';

abstract class BmiCalculatorState {}

class BmiCalculatorInitial extends BmiCalculatorState {}

class BmiCalculatorLoading extends BmiCalculatorState {}

class BmiCalculatorSuccess extends BmiCalculatorState {
  final BmiResult result;

  BmiCalculatorSuccess({required this.result});
}

class BmiCalculatorError extends BmiCalculatorState {
  final String message;

  BmiCalculatorError({required this.message});
}
