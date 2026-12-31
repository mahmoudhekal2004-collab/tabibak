import 'doctor.dart';

enum AppointmentStatus { upcoming, completed, cancelled }

class Appointment {
  final Doctor doctor;
  DateTime dateTime;
  AppointmentStatus status;

  Appointment({
    required this.doctor,
    required this.dateTime,
    this.status = AppointmentStatus.upcoming,
  });
}
