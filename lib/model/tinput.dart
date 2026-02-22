class TotalInput {
  final double preg;     // 임신횟수
  final double bls;      // 혈당
  final double blp;      // 혈압
  final double skin;     // 피부두께
  final double insulin;  // 인슐린
  final double bmi;      // BMI
  final double fam;      // 가족력지표
  final double age;      // 나이

  TotalInput({
    required this.preg,
    required this.bls,
    required this.blp,
    required this.skin,
    required this.insulin,
    required this.bmi,
    required this.fam,
    required this.age,
  });

  factory TotalInput.fromJson(Map<String, dynamic> json) {
    return TotalInput(
      preg: (json['preg'] ?? 0).toDouble(),
      bls: (json['bls'] ?? 0).toDouble(),
      blp: (json['blp'] ?? 0).toDouble(),
      skin: (json['skin'] ?? 0).toDouble(),
      insulin: (json['insulin'] ?? 0).toDouble(),
      bmi: (json['bmi'] ?? 0).toDouble(),
      fam: (json['fam'] ?? 0).toDouble(),
      age: (json['age'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'preg': preg,
      'bls': bls,
      'blp': blp,
      'skin': skin,
      'insulin': insulin,
      'bmi': bmi,
      'fam': fam,
      'age': age,
    };
  }
}