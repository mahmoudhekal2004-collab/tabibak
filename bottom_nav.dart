import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/doctors/search_doctor_screen.dart';
import '../screens/appointments/my_appointments_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../utils/navigation.dart';

class BottomNav extends StatelessWidget {
  final int index;
  const BottomNav({super.key, required this.index});

  @override
  Widget build(BuildContext context) => NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          if (i == 0 && index != 0) replace(context, const HomeScreen());
          if (i == 1 && index != 1) replace(context, const SearchDoctorScreen());
          if (i == 2 && index != 2) replace(context, const MyAppointmentsScreen());
          if (i == 3 && index != 3) replace(context, const ProfileScreen());
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Appointments'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      );
}
