import 'package:flutter_bloc/flutter_bloc.dart';

part 'gender_state.dart';

class GenderCubit extends Cubit<GenderState> {
  GenderCubit() : super(GenderState(selectedGender: ''));

  void selectGender(String gender) {
    emit(GenderState(selectedGender: gender));
  }

  void reset() {
    emit(GenderState(selectedGender: ''));
  }
}
