import 'package:flutter/material.dart';
import '../../widgets/specialty_chip.dart';
import '../../utils/navigation.dart';
import 'search_results_screen.dart';
import 'filter_screen.dart';

class SearchDoctorScreen extends StatefulWidget {
  const SearchDoctorScreen({super.key});

  @override
  State<SearchDoctorScreen> createState() => _SearchDoctorScreenState();
}

class _SearchDoctorScreenState extends State<SearchDoctorScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search([String? specialty]) {
    go(context, SearchResultsScreen(
      query: _searchController.text.trim(),
      filter: specialty,
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Search Doctor'),
          actions: [
            IconButton(
              tooltip: 'Filters',
              onPressed: () => go(context, const FilterScreen()),
              icon: const Icon(Icons.tune),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                decoration: const InputDecoration(
                  hintText: 'Search by doctor name or clinic...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Or search by specialty',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
              const SizedBox(height: 14),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  'General Practitioner', 'Cardiologist', 'Dentist',
                  'Dermatologist', 'Pediatrician', 'Orthopedic',
                  'Ophthalmologist', 'Neurologist', 'All Specialties',
                ].map((s) => SizedBox(
                  width: 155,
                  child: SpecialtyChip(s, onTap: () => _search(s)),
                )).toList(),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _search(),
                  icon: const Icon(Icons.search),
                  label: const Text('Search'),
                ),
              ),
            ],
          ),
        ),
      );
}
