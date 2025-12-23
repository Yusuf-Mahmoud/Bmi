import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/features/home/cubit/state.dart';

class GenderCubit extends Cubit<GenderState> {
  GenderCubit() : super(GenderState(selectedGender: ''));

  void selectGender(String gender) {
    emit(GenderState(selectedGender: gender));
  }
}
