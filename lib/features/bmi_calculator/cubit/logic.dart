import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/features/bmi_calculator/cubit/state.dart';

class BmiCubit extends Cubit<BmiState> {
  BmiCubit() : super(BmiState());

  void increaseWeight() {
    emit(state.copyWith(weight: state.weight + 1));
  }

  void decreaseWeight() {
    emit(state.copyWith(weight: state.weight - 1));
  }

  void increaseAge() {
    emit(state.copyWith(age: state.age + 1));
  }

  void decreaseAge() {
    emit(state.copyWith(age: state.age - 1));
  }

  void changeHeight(double value) {
    emit(state.copyWith(height: value));
  }
}
