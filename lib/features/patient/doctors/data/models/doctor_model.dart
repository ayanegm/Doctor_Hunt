class DoctorModel {
  final String name;
  final String speciality;
  final String id;
  final String? imageUrl;
  final List<String> availableDays;
  final String startTime;
  final String endTime;
  final int slotDuration;

  DoctorModel({
    this.imageUrl,
    required this.id,
    required this.name,
    required this.speciality,
    this.availableDays = const [],
    this.startTime = '09:00 AM',
    this.endTime = '05:00 PM',
    this.slotDuration = 30,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    final availability = json['availability'] as Map<String, dynamic>?;
    final rawDays = availability?['availableDays'] ?? json['availableDays'];

    return DoctorModel(
      name: json['name'] ?? '',
      id: json['id'] ?? '',
      speciality: json['speciality'] ?? '',
      imageUrl: json['imageUrl'],
      availableDays: rawDays is List
          ? rawDays.map((e) => e.toString()).toList()
          : const [],
      startTime: (availability?['startTime'] ?? json['startTime'] ?? '09:00 AM')
          .toString(),
      endTime: (availability?['endTime'] ?? json['endTime'] ?? '05:00 PM')
          .toString(),
      slotDuration:
          (availability?['slotDuration'] ?? json['slotDuration'] ?? 30) as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'speciality': speciality,
      'imageUrl': imageUrl ?? '',
      'availability': {
        'availableDays': availableDays,
        'startTime': startTime,
        'endTime': endTime,
        'slotDuration': slotDuration,
      },
    };
  }
}