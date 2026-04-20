class StatisticsModel {
  final String number;
  final String label;

  StatisticsModel({
    required this.number,
    required this.label,
  });

  factory StatisticsModel.fromJson(Map<String, dynamic> json) {
    return StatisticsModel(
      number: json['number'] as String,
      label: json['label'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'label': label,
    };
  }
}
