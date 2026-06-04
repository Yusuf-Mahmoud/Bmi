part of 'input_cubit.dart';

class InputState {
  final double height;
  final int weight;
  final int age;

  InputState({this.height = 150, this.weight = 65, this.age = 20});

  InputState copyWith({double? height, int? weight, int? age}) {
    return InputState(
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}
