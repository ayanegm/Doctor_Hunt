import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/enum/appointment_status.dart';

class AppointmentModel {
  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final String? doctorImage;
  final String patientId;
  final String patientName;
  final String? patientImage;
  final DateTime date;
  final String timeSlot; 
  final double price;
  final String? clinicAddress;
  final AppointmentStatus status;

  const AppointmentModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    this.doctorImage,
    required this.patientId,
    required this.patientName,
    this.patientImage,
    required this.date,
    required this.timeSlot,
    required this.price,
    this.clinicAddress,
    required this.status,
  });

  factory AppointmentModel.fromMap(Map<String, dynamic> map, String docId) {
    return AppointmentModel(
      id: docId,
      doctorId: map['doctorId'] ?? '',
      doctorName: map['doctorName'] ?? '',
      doctorSpecialty: map['doctorSpecialty'] ?? '',
      doctorImage: map['doctorImage'],
      patientId: map['patientId'] ?? '',
      patientName: map['patientName'] ?? '',
      patientImage: map['patientImage'],
      date: map['date'] is Timestamp
          ? (map['date'] as Timestamp).toDate()
          : DateTime.tryParse(map['date']?.toString() ?? '') ?? DateTime.now(),
      timeSlot: map['timeSlot'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      clinicAddress: map['clinicAddress'],
      status: _statusFromString(map['status']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'doctorId': doctorId,
      'doctorName': doctorName,
      'doctorSpecialty': doctorSpecialty,
      'doctorImage': doctorImage,
      'patientId': patientId,
      'patientName': patientName,
      'patientImage': patientImage,
      'date': Timestamp.fromDate(date),
      'timeSlot': timeSlot,
      'price': price,
      'clinicAddress': clinicAddress,
      'status': status.name, // "upcoming" | "completed" | "cancelled"
    };
  }

  static AppointmentStatus _statusFromString(String? value) {
    return AppointmentStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AppointmentStatus.upcoming,
    );
  }
}