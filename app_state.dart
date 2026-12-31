import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/doctors.dart';
import '../models/appointment.dart';
import '../models/doctor.dart';

class AppState {
  static Doctor selectedDoctor = doctors.first;
  static final List<Appointment> appointments = [];
  static String currentUserName = 'Mahmoud';
  static String currentUserPhone = '';
  static const _appointmentsKey = 'tabibak_appointments_v1';
  static const _nameKey = 'tabibak_user_name';
  static const _phoneKey = 'tabibak_user_phone';

  static Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    currentUserPhone = prefs.getString(_phoneKey) ?? '';

    // Mahmoud is the default demo name. Migrate the old hard-coded Farah
    // placeholder only when there is no saved phone/account information.
    final savedName = prefs.getString(_nameKey)?.trim();
    final isOldPlaceholder =
        savedName != null && savedName.toLowerCase() == 'farah' && currentUserPhone.isEmpty;
    if (savedName == null || savedName.isEmpty || isOldPlaceholder) {
      currentUserName = 'Mahmoud';
      await prefs.setString(_nameKey, currentUserName);
    } else {
      currentUserName = savedName;
    }
    final raw = prefs.getString(_appointmentsKey);
    appointments.clear();
    if (raw != null) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        for (final item in decoded) {
          final map = item as Map<String, dynamic>;
          final doctorName = map['doctorName'] as String?;
          final matchingDoctors = doctors.where((d) => d.name == doctorName);
          final doctor = matchingDoctors.isEmpty ? null : matchingDoctors.first;
          if (doctor == null) continue;
          final statusName = map['status'] as String? ?? 'upcoming';
          final status = AppointmentStatus.values.firstWhere(
            (s) => s.name == statusName,
            orElse: () => AppointmentStatus.upcoming,
          );
          appointments.add(Appointment(
            doctor: doctor,
            dateTime: DateTime.parse(map['dateTime'] as String),
            status: status,
          ));
        }
      } catch (_) {
        // Ignore damaged local cache instead of preventing the app from opening.
        appointments.clear();
      }
    }
    if (appointments.isEmpty && raw == null) {
      appointments.addAll([
        Appointment(doctor: doctors.first, dateTime: _atNextAvailableDay(1, 10)),
        Appointment(doctor: doctors[2], dateTime: _atNextAvailableDay(2, 11, 30)),
        Appointment(doctor: doctors[3], dateTime: _atNextAvailableDay(4, 13)),
      ]);
      await _persistAppointments();
    }
  }

  static DateTime _atNextAvailableDay(int daysAhead, int hour, [int minute = 0]) {
    final date = DateTime.now().add(Duration(days: daysAhead));
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  static Future<void> saveAppointment(Appointment appointment) async {
    final index = appointments.indexWhere((a) => identical(a, appointment));
    if (index == -1) {
      appointments.add(appointment);
    }
    await _persistAppointments();
  }

  static Future<void> updateAppointment(Appointment original, DateTime newDate) async {
    original.dateTime = newDate;
    await _persistAppointments();
  }

  static Future<void> cancelAppointment(Appointment appointment) async {
    appointment.status = AppointmentStatus.cancelled;
    await _persistAppointments();
  }

  static Future<void> saveUser({required String name, required String phone}) async {
    final cleanName = name.trim();
    final cleanPhone = phone.trim();
    if (cleanName.length < 2) {
      throw ArgumentError('The user name must contain at least 2 characters.');
    }
    currentUserName = cleanName;
    currentUserPhone = cleanPhone;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, cleanName);
    await prefs.setString(_phoneKey, cleanPhone);
  }

  static Future<void> _persistAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    final data = appointments.map((a) => {
      'doctorName': a.doctor.name,
      'dateTime': a.dateTime.toIso8601String(),
      'status': a.status.name,
    }).toList();
    await prefs.setString(_appointmentsKey, jsonEncode(data));
  }
}

