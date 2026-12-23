import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/core/services/cloudinary_service.dart';
import 'package:doctor_hunt/features/admin/data/service/admin_service.dart';
import 'package:doctor_hunt/features/patient/doctors/data/models/doctor_model.dart';

class AdminRepository {
  final AdminService _adminService;

  AdminRepository({required AdminService adminService})
      : _adminService = adminService;
  //   final AdminService _adminService;

  // AdminRepository(this._adminService);
  Future<String> createDoctor({
    required String name,
    required String speciality,
    required File? imageFile,
    List<String>? availableDays,
    String? startTime, // مثال: "09:00 AM"
    String? endTime, // مثال: "05:00 PM"
    int? slotDuration, // بالدقائق، مثال: 30
  }) async {
    final String uniqueId =
        FirebaseFirestore.instance.collection('doctors').doc().id;

    String? imageUrl;
    if (imageFile != null) {
      imageUrl = await CloudinaryService.uploadImage(imageFile);
    }

    final DoctorModel doctorModel = DoctorModel(
      id: uniqueId,
      name: name,
      speciality: speciality,
      imageUrl: imageUrl ?? '',
      availableDays: availableDays ?? const [],
      startTime: startTime ?? '09:00 AM',
      endTime: endTime ?? '05:00 PM',
      slotDuration: slotDuration ?? 30,
    );

    await _adminService.addDocotr(doctorModel);
    return uniqueId;
  }

  Future<QuerySnapshot> getAllDoctors() async {
    return await _adminService.getAllDoctors();
  }

  Future<void> updateDoctor(DoctorModel doctorModel) async {
    await _adminService.updateDoctor(doctorModel);
  }

  Future<void> deleteDoctor(String uid) async {
    try {
      await _adminService.deleteDoctor(uid);
    } catch (e) {
      throw Exception('Failed to delete doctor: $e');
    }
  }
}
