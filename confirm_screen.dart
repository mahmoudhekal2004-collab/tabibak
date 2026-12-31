import 'package:flutter/material.dart';
import '../../models/appointment.dart';
import '../../utils/app_theme.dart';
import '../../utils/date_time_utils.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import 'my_appointments_screen.dart';
import '../home/home_screen.dart';

class ConfirmScreen extends StatelessWidget {
  final Appointment appointment;
  const ConfirmScreen({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Appointment Confirmed')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline,
                  size: 78, color: purple),
              const SizedBox(height: 18),
              const Text('Appointment Saved Successfully!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21)),
              const SizedBox(height: 12),
              const Text('Your appointment details:',
                  style: TextStyle(color: muted)),
              const SizedBox(height: 8),
              Text(appointment.doctor.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(formatDateTime(appointment.dateTime),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              PrimaryButton(
                'My Appointments',
                onTap: () => replace(context, const MyAppointmentsScreen()),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => replace(context, const HomeScreen()),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      );
}
