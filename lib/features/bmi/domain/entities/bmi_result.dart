class BmiResult {
  final double bmiValue;
  final String status;
  final int weight;
  final double height;
  final int age;
  final String gender;
  final double minHealthyWeight;
  final double maxHealthyWeight;

  BmiResult({
    required this.bmiValue,
    required this.status,
    required this.weight,
    required this.height,
    required this.age,
    required this.gender,
    required this.minHealthyWeight,
    required this.maxHealthyWeight,
  });
}
