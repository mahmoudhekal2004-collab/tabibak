import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../utils/app_theme.dart';

class DoctorTile extends StatelessWidget {
  final Doctor doctor;
  final String? appointmentInfo;
  final VoidCallback onTap;

  const DoctorTile({
    super.key,
    required this.doctor,
    required this.onTap,
    this.appointmentInfo,
  });

  Widget _avatar() => CircleAvatar(
        radius: 27,
        backgroundColor: pale,
        child: doctor.imageUrl == null
            ? const Icon(Icons.person, color: purple)
            : ClipOval(
                child: Image.network(
                  doctor.imageUrl!,
                  width: 54,
                  height: 54,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.person, color: purple, size: 30),
                  loadingBuilder: (context, child, progress) => progress == null
                      ? child
                      : const Center(child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))),
                ),
              ),
      );

  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Color(0xFFECEAF2)),
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          leading: _avatar(),
          title: Text(doctor.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text(
            '${doctor.specialty}\n${doctor.location}'
            '${appointmentInfo == null ? '' : '\n$appointmentInfo'}',
            maxLines: appointmentInfo == null ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: muted),
          ),
          isThreeLine: appointmentInfo != null,
          trailing: SizedBox(
            width: 58,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('⭐ ${doctor.rating}', style: const TextStyle(fontSize: 12)),
                const Icon(Icons.chevron_right, color: muted),
              ],
            ),
          ),
        ),
      );
}
