import 'package:flutter/material.dart';
import '../../data/doctors.dart';
import '../../state/app_state.dart';
import '../../utils/navigation.dart';
import '../../widgets/doctor_tile.dart';
import 'doctor_profile_screen.dart';
import 'filter_screen.dart';

class SearchResultsScreen extends StatelessWidget {
  final String? filter;
  final String query;
  final String location;
  final bool onlineOnly;
  final bool insuranceOnly;

  const SearchResultsScreen({
    super.key,
    this.filter,
    this.query = '',
    this.location = '',
    this.onlineOnly = false,
    this.insuranceOnly = false,
  });

  String _normalize(String value) => value.trim().toLowerCase();

  @override
  Widget build(BuildContext context) {
    final normalizedFilter = _normalize(filter ?? '');
    final normalizedQuery = _normalize(query);
    final normalizedLocation = _normalize(location);
    final list = doctors.where((doctor) {
      final specialtyMatches = normalizedFilter.isEmpty ||
          normalizedFilter == 'all specialties' ||
          _normalize(doctor.specialty) == normalizedFilter ||
          (normalizedFilter == 'pediatrics' && doctor.specialty == 'Pediatrician');
      final queryMatches = normalizedQuery.isEmpty ||
          _normalize(doctor.name).contains(normalizedQuery) ||
          _normalize(doctor.specialty).contains(normalizedQuery) ||
          _normalize(doctor.location).contains(normalizedQuery);
      final locationMatches = normalizedLocation.isEmpty ||
          _normalize(doctor.location).contains(normalizedLocation);
      return specialtyMatches && queryMatches && locationMatches &&
          (!onlineOnly || doctor.onlineConsultation) &&
          (!insuranceOnly || doctor.acceptsInsurance);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Results'),
        actions: [
          IconButton(
            tooltip: 'Filters',
            onPressed: () => go(context, FilterScreen(
              initialSpecialty: filter,
              initialQuery: query,
              initialLocation: location,
              initialOnline: onlineOnly,
              initialInsurance: insuranceOnly,
            )),
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${list.length} Doctors Found',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 12),
            if (list.isEmpty)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off, size: 52, color: Colors.grey),
                      SizedBox(height: 10),
                      Text('No doctors match your search.'),
                      Text('Try changing the name or filters.',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final doctor = list[index];
                    return DoctorTile(
                      doctor: doctor,
                      onTap: () {
                        AppState.selectedDoctor = doctor;
                        go(context, const DoctorProfileScreen());
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
