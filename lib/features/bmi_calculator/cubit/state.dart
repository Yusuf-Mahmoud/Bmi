class BmiState {
  final double height;
  final int weight;
  final int age;

  BmiState({
    this.height = 150,
    this.weight = 65,
    this.age = 20,
  });

  BmiState copyWith({
    double? height,
    int? weight,
    int? age,
  }) {
    return BmiState(
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}
