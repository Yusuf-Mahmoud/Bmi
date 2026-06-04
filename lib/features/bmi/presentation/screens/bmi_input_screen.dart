import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/core/colors_manager.dart';
import 'package:nti_ass3/core/utils/context_extensions.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/bmi_calculator/bmi_calculator_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/input/input_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/widgets/counter_box_widget.dart';
import 'package:nti_ass3/features/bmi/presentation/widgets/height_slider_widget.dart';
import 'package:nti_ass3/features/bmi/presentation/widgets/result_dialog_widget.dart';

class BmiInputScreen extends StatefulWidget {
  final String gender;

  const BmiInputScreen({super.key, required this.gender});

  @override
  State<BmiInputScreen> createState() => _BmiInputScreenState();
}

class _BmiInputScreenState extends State<BmiInputScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: BlocListener<BmiCalculatorCubit, dynamic>(
        listener: (context, state) {
          if (state is BmiCalculatorSuccess) {
            showDialog(
              context: context,
              barrierColor: Colors.grey.withValues(alpha: 0.5),
              builder: (context) {
                return Dialog(
                  backgroundColor: Colors.transparent,
                  insetPadding: EdgeInsets.all(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: ResultDialogWidget(result: state.result),
                  ),
                );
              },
            );
          }
        },
        child: BlocBuilder<InputCubit, InputState>(
          builder: (context, inputState) {
            final inputCubit = context.read<InputCubit>();
            final bmiCalculatorCubit = context.read<BmiCalculatorCubit>();

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildInstructionText(context),
                  SizedBox(height: context.height * 0.02),
                  _buildGenderText(context),
                  SizedBox(height: context.height * 0.04),
                  _buildCountersRow(context, inputState, inputCubit),
                  SizedBox(height: context.height * 0.04),
                  HeightSliderWidget(
                    height: inputState.height,
                    onHeightChanged: (value) {
                      inputCubit.changeHeight(value);
                    },
                  ),
                  Spacer(),
                  _buildCalculateButton(
                    context,
                    bmiCalculatorCubit,
                    inputState,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "BMI",
            style: TextStyle(
              color: ColorsManager.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 5),
          Text(
            "Calculator",
            style: TextStyle(
              color: ColorsManager.secondaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionText(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "Please Modify the values:",
        style: TextStyle(
          fontSize: context.width * 0.05,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildGenderText(BuildContext context) {
    return Text(
      "Gender: ${widget.gender}",
      style: TextStyle(
        fontSize: context.width * 0.045,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildCountersRow(
    BuildContext context,
    InputState inputState,
    InputCubit inputCubit,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CounterBoxWidget(
          title: "Weight",
          value: inputState.weight,
          onAdd: () => inputCubit.increaseWeight(),
          onMinus: () => inputCubit.decreaseWeight(),
          color: ColorsManager.secondaryColor,
        ),
        CounterBoxWidget(
          title: "Age",
          value: inputState.age,
          onAdd: () => inputCubit.increaseAge(),
          onMinus: () => inputCubit.decreaseAge(),
          color: ColorsManager.secondaryColor,
        ),
      ],
    );
  }

  Widget _buildCalculateButton(
    BuildContext context,
    BmiCalculatorCubit bmiCalculatorCubit,
    InputState inputState,
  ) {
    return BlocBuilder<BmiCalculatorCubit, dynamic>(
      builder: (context, state) {
        bool isLoading = state is BmiCalculatorLoading;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorsManager.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: isLoading
                ? null
                : () {
                    bmiCalculatorCubit.calculateBmi(
                      weight: inputState.weight.toDouble(),
                      height: inputState.height,
                      age: inputState.age,
                      gender: widget.gender,
                    );
                  },
            child: isLoading
                ? SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    "Calculate BMI",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
          ),
        );
      },
    );
  }
}
