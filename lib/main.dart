import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_ass3/features/bmi/data/datasources/bmi_local_datasource_impl.dart';
import 'package:nti_ass3/features/bmi/data/repositories/bmi_repository_impl.dart';
import 'package:nti_ass3/features/bmi/domain/usecases/calculate_bmi_usecase.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/bmi_calculator/bmi_calculator_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/gender/gender_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/cubits/input/input_cubit.dart';
import 'package:nti_ass3/features/bmi/presentation/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize dependencies
    final localDataSource = BmiLocalDataSourceImpl();
    final repository = BmiRepositoryImpl(localDataSource: localDataSource);
    final calculateBmiUsecase = CalculateBmiUsecase(repository: repository);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GenderCubit()),
        BlocProvider(create: (context) => InputCubit()),
        BlocProvider(
          create: (context) =>
              BmiCalculatorCubit(calculateBmiUsecase: calculateBmiUsecase),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BMI Calculator',
        home: const HomeScreen(),
      ),
    );
  }
}
