import 'package:flutter/material.dart';
import 'package:nti_ass3/features/bmi_calculator/cubit/logic.dart';
import 'package:nti_ass3/features/home/cubit/logic.dart';
import 'package:nti_ass3/features/home/homescreen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GenderCubit()),
        BlocProvider(create: (context) => BmiCubit()),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Homescreen()),
    );
  }
}
