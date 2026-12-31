import 'package:flutter/material.dart';
import '../../models/appointment.dart';
import '../../state/app_state.dart';
import '../../utils/date_time_utils.dart';
import '../../utils/navigation.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/doctor_tile.dart';
import '../../widgets/primary_button.dart';
import '../doctors/search_doctor_screen.dart';
import 'reschedule_screen.dart';

class MyAppointmentsScreen extends StatefulWidget {
  const MyAppointmentsScreen({super.key});

  @override
  State<MyAppointmentsScreen> createState() => _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends State<MyAppointmentsScreen> {
  Future<void> _cancel(Appointment appointment) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel appointment?'),
        content: const Text('This appointment will be moved to cancelled status.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Cancel appointment')),
        ],
      ),
    );
    if (confirmed == true) {
      await AppState.cancelAppointment(appointment);
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final upcoming = AppState.appointments
        .where((a) => a.status == AppointmentStatus.upcoming)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: const Text('My Appointments')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Expanded(
              child: upcoming.isEmpty
                  ? const Center(child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [Icon(Icons.event_available, size: 52, color: Colors.grey),
                        SizedBox(height: 10), Text('You have no upcoming appointments.')],
                    ))
                  : ListView.builder(
                      itemCount: upcoming.length,
                      itemBuilder: (context, index) {
                        final appointment = upcoming[index];
                        return Column(
                          children: [
                            DoctorTile(
                              doctor: appointment.doctor,
                              appointmentInfo: formatDateTime(appointment.dateTime),
                              onTap: () {
                                AppState.selectedDoctor = appointment.doctor;
                                go(context, RescheduleScreen(appointment: appointment));
                              },
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () => _cancel(appointment),
                                icon: const Icon(Icons.cancel_outlined, size: 17),
                                label: const Text('Cancel appointment'),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            PrimaryButton('Book New Appointment',
              onTap: () => go(context, const SearchDoctorScreen())),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNav(index: 2),
    );
  }
}
