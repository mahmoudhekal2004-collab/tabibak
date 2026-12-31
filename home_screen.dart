import 'package:flutter/material.dart';
import '../../data/doctors.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../utils/navigation.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/doctor_tile.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/specialty_chip.dart';
import '../doctors/doctor_profile_screen.dart';
import '../doctors/search_doctor_screen.dart';
import '../doctors/search_results_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
            children: [
              Row(children: [
                const Icon(Icons.favorite, color: purple, size: 25),
                const SizedBox(width: 6),
                const Text('Tabibak', style: TextStyle(color: purple, fontWeight: FontWeight.bold, fontSize: 20)),
                const Spacer(),
                InkWell(
                  onTap: () => go(context, const ProfileScreen()),
                  borderRadius: BorderRadius.circular(30),
                  child: const CircleAvatar(backgroundColor: pale, child: Icon(Icons.person, color: purple)),
                ),
              ]),
              const SizedBox(height: 22),
              Text('Hello, ${AppState.currentUserName}!', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('How can we help you today?', style: TextStyle(color: muted)),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: pale, borderRadius: BorderRadius.circular(16)),
                child: const Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Find the right doctor for you', style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
                    SizedBox(height: 6),
                    Text('Book your appointment easily', style: TextStyle(color: muted, fontSize: 12)),
                  ])),
                  Icon(Icons.medical_services, color: purple, size: 42),
                ]),
              ),
              const SizedBox(height: 18),
              PrimaryButton('Search Doctor', onTap: () => go(context, const SearchDoctorScreen())),
              const SizedBox(height: 20),
              const Text('Specialties', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  'General Practitioner', 'Cardiologist', 'Dentist', 'Dermatologist',
                  'Pediatrician', 'Orthopedic', 'Ophthalmologist', 'Neurologist', 'All Specialties',
                ].map((specialty) => SpecialtyChip(
                  specialty,
                  onTap: () => go(context, SearchResultsScreen(filter: specialty)),
                )).toList(),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Featured Doctors', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  TextButton(onPressed: () => go(context, const SearchResultsScreen()), child: const Text('See all')),
                ],
              ),
              ...doctors.take(3).map((doctor) => DoctorTile(
                doctor: doctor,
                onTap: () {
                  AppState.selectedDoctor = doctor;
                  go(context, const DoctorProfileScreen());
                },
              )),
            ],
          ),
        ),
        bottomNavigationBar: const BottomNav(index: 0),
      );
}
