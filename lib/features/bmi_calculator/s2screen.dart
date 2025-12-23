import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';
import 'package:nti_ass3/features/bmi_calculator/cubit/logic.dart';
import 'package:nti_ass3/features/bmi_calculator/cubit/state.dart';
import 'package:nti_ass3/features/bmi_calculator/widget/counter_box.dart';
import 'package:nti_ass3/features/result/bmicalculate.dart';
import 'package:nti_ass3/features/result/widget/bmirsl.dart';

class SecondScreen extends StatefulWidget {
  final String gender;

  const SecondScreen({super.key, required this.gender});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "BMI",
              style: TextStyle(
                color: ColorsManager.primarycolor,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 5),
            Text(
              "Calculator",
              style: TextStyle(
                color: ColorsManager.secondarycolor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<BmiCubit, BmiState>(
        builder: (context, state) {
          final bmiCubit = context.read<BmiCubit>();
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Please Modify the values:",
                    style: TextStyle(
                      fontSize: context.width * 0.05,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: context.height * 0.02),
                Text(
                  "Gender: ${widget.gender}",
                  style: TextStyle(
                    fontSize: context.width * 0.045,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: context.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CounterBox(
                      title: "Weight",
                      value: state.weight,
                      onAdd: () => bmiCubit.increaseWeight(),
                      onMinus: () => bmiCubit.decreaseWeight(),
                      color: ColorsManager.secondarycolor,
                    ),
                    CounterBox(
                      title: "Age",
                      value: state.age,
                      onAdd: () => bmiCubit.increaseAge(),
                      onMinus: () => bmiCubit.decreaseAge(),
                      color: ColorsManager.secondarycolor,
                    ),
                  ],
                ),

                SizedBox(height: context.height * 0.04),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ColorsManager.secondarycolor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Height",
                        style: TextStyle(
                          fontSize: context.width * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.02),
                      Text(
                        "${state.height.toInt()} cm",
                        style: TextStyle(
                          fontSize: context.width * 0.1,
                          fontWeight: FontWeight.w700,
                          color: ColorsManager.secondarycolor,
                        ),
                      ),
                      Slider(
                        value: state.height,
                        min: 100,
                        max: 220,
                        activeColor: ColorsManager.secondarycolor,
                        inactiveColor: Colors.grey,
                        onChanged: (value) {
                          bmiCubit.changeHeight(value);
                        },
                      ),
                    ],
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.primarycolor,
                      padding: EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      final result = calculateBMI(
                        age: state.age,
                        selectedGender: widget.gender,
                        height: state.height,
                        weight: state.weight.toDouble(),
                      );

                      showDialog(
                        context: context,
                        barrierColor: Colors.grey.withOpacity(0.5),
                        builder: (context) {
                          return Dialog(
                            backgroundColor: Colors.transparent,
                            insetPadding: EdgeInsets.all(20),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                              child: ResultDialog(result: result),
                            ),
                          );
                        },
                      );
                    },
                    child: Text(
                      "Calculate BMI",
                      style: TextStyle(fontSize: 22, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
