import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';
import 'package:nti_ass3/features/bmi_calculator/s2screen.dart';
import 'package:nti_ass3/features/home/cubit/logic.dart';
import 'package:nti_ass3/features/home/cubit/state.dart';
import 'package:nti_ass3/features/home/widget/select_gender.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'BMI',
                        style: TextStyle(
                          fontSize: context.width * 0.08,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.secondarycolor,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Calculator',
                        style: TextStyle(
                          fontSize: context.width * 0.08,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.primarycolor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.height * 0.05),
                  Text(
                    'Please choose your gender',
                    style: TextStyle(
                      fontSize: context.width * 0.06,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: context.height * 0.05),
                  GenderSelection(
                    gender: 'Male',
                    imagePath: 'assets/male.png',
                    isSelected: state.selectedGender == 'Male',
                    unselectedColor: ColorsManager.primarycolor,
                    onTap: () {
                      genderCubit.selectGender('Male');
                    },
                  ),
                  SizedBox(height: context.height * 0.05),
                  GenderSelection(
                    gender: 'Female',
                    imagePath: 'assets/female.png',
                    isSelected: state.selectedGender == 'Female',
                    unselectedColor: ColorsManager.secondarycolor,
                    onTap: () {
                      genderCubit.selectGender('Female');
                    },
                  ),
                  SizedBox(height: context.height * 0.09),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SecondScreen(gender: state.selectedGender),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsManager.primarycolor,
                          padding: EdgeInsets.symmetric(
                            horizontal: 50.0,
                            vertical: 15.0,
                          ),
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
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
