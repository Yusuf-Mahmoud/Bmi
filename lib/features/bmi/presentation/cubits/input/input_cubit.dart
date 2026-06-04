import 'package:flutter_bloc/flutter_bloc.dart';

part 'input_state.dart';

class InputCubit extends Cubit<InputState> {
  InputCubit() : super(InputState());

  void increaseWeight() {
    emit(state.copyWith(weight: state.weight + 1));
  }

  void decreaseWeight() {
    if (state.weight > 1) {
      emit(state.copyWith(weight: state.weight - 1));
    }
  }

  void increaseAge() {
    emit(state.copyWith(age: state.age + 1));
  }

  void decreaseAge() {
    if (state.age > 1) {
      emit(state.copyWith(age: state.age - 1));
    }
  }

  void changeHeight(double value) {
    emit(state.copyWith(height: value));
  }

  void reset() {
    emit(InputState());
  }
}
