import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import '../appointments/reschedule_screen.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final d = AppState.selectedDoctor;
    return Scaffold(
      appBar: AppBar(title: const Text('Doctor Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 52,
                    backgroundColor: pale,
                    child: d.imageUrl == null
                        ? const Icon(Icons.person, size: 54, color: purple)
                        : ClipOval(
                            child: Image.network(
                              d.imageUrl!,
                              width: 104,
                              height: 104,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 54, color: purple),
                            ),
                          ),
                  ),
                  const SizedBox(height: 10),
                  Text(d.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  Text(d.specialty, style: const TextStyle(color: muted)),
                  Text('⭐ ${d.rating} (${d.reviews} reviews)'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Biography', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 6),
            const Text('Experienced specialist providing patient-focused care and professional medical consultations.', style: TextStyle(color: muted)),
            const SizedBox(height: 18),
            const Text('Services Offered', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 8),
            Text('General Consultation • Follow-up${d.onlineConsultation ? ' • Online Consultation' : ''}', style: const TextStyle(color: muted)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: Icon(d.onlineConsultation ? Icons.videocam : Icons.videocam_off, size: 17),
                  label: Text(d.onlineConsultation ? 'Online available' : 'Clinic visits only'),
                ),
                Chip(
                  avatar: Icon(d.acceptsInsurance ? Icons.verified_outlined : Icons.info_outline, size: 17),
                  label: Text(d.acceptsInsurance ? 'Accepts insurance' : 'No insurance'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.location_on, color: purple),
              title: Text(d.location),
              subtitle: const Text('Clinic location'),
            ),
            const SizedBox(height: 24),
            PrimaryButton('Book Appointment', onTap: () => go(context, const RescheduleScreen())),
          ],
        ),
      ),
    );
  }
}
