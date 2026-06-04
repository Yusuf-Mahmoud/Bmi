import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/gender/gender_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/screens/bmi_input_screen.dart';
import 'package:nti_ass3/features/bmi/presentation/widgets/gender_selection_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<GenderCubit, GenderState>(
          builder: (context, state) {
            final genderCubit = context.read<GenderCubit>();
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context),
                  SizedBox(height: context.height * 0.05),
                  _buildTitle(context),
                  SizedBox(height: context.height * 0.05),
                  GenderSelectionWidget(
                    gender: 'Male',
                    imagePath: 'assets/male.png',
                    isSelected: state.selectedGender == 'Male',
                    unselectedColor: ColorsManager.primaryColor,
                    onTap: () {
                      genderCubit.selectGender('Male');
                    },
                  ),
                  SizedBox(height: context.height * 0.05),
                  GenderSelectionWidget(
                    gender: 'Female',
                    imagePath: 'assets/female.png',
                    isSelected: state.selectedGender == 'Female',
                    unselectedColor: ColorsManager.secondaryColor,
                    onTap: () {
                      genderCubit.selectGender('Female');
                    },
                  ),
                  SizedBox(height: context.height * 0.09),
                  _buildNextButton(context, state, genderCubit),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'BMI',
          style: TextStyle(
            fontSize: context.width * 0.08,
            fontWeight: FontWeight.bold,
            color: ColorsManager.secondaryColor,
          ),
        ),
        SizedBox(width: 5),
        Text(
          'Calculator',
          style: TextStyle(
            fontSize: context.width * 0.08,
            fontWeight: FontWeight.bold,
            color: ColorsManager.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      'Please choose your gender',
      style: TextStyle(
        fontSize: context.width * 0.06,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildNextButton(
    BuildContext context,
    GenderState state,
    GenderCubit genderCubit,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: state.selectedGender.isEmpty
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BmiInputScreen(gender: state.selectedGender),
                    ),
                  );
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.primaryColor,
            disabledBackgroundColor: Colors.grey,
            padding: EdgeInsets.symmetric(horizontal: 50.0, vertical: 15.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
          ),
          child: Text(
            'Next',
            style: TextStyle(
              fontSize: context.width * 0.05,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
