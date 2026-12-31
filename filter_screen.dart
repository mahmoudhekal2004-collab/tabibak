import 'package:flutter/material.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import 'search_results_screen.dart';

class FilterScreen extends StatefulWidget {
  final String? initialSpecialty;
  final String initialQuery;
  final String initialLocation;
  final bool initialOnline;
  final bool initialInsurance;

  const FilterScreen({
    super.key,
    this.initialSpecialty,
    this.initialQuery = '',
    this.initialLocation = '',
    this.initialOnline = false,
    this.initialInsurance = false,
  });

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late String specialty;
  late bool online;
  late bool insurance;
  late final TextEditingController locationController;

  static const specialties = [
    'All Specialties', 'General Practitioner', 'Cardiologist',
    'Dermatologist', 'Pediatrician', 'Dentist', 'Orthopedic',
    'Ophthalmologist', 'Neurologist',
  ];

  @override
  void initState() {
    super.initState();
    specialty = widget.initialSpecialty != null && specialties.contains(widget.initialSpecialty)
        ? widget.initialSpecialty!
        : 'All Specialties';
    online = widget.initialOnline;
    insurance = widget.initialInsurance;
    locationController = TextEditingController(text: widget.initialLocation);
  }

  @override
  void dispose() {
    locationController.dispose();
    super.dispose();
  }

  void _reset() => setState(() {
    specialty = 'All Specialties';
    online = false;
    insurance = false;
    locationController.clear();
  });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Filters'),
          actions: [TextButton(onPressed: _reset, child: const Text('Reset'))],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Specialty', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: specialty,
                isExpanded: true,
                items: specialties.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (value) => setState(() => specialty = value ?? specialty),
              ),
              const SizedBox(height: 18),
              const Text('Location', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(
                  hintText: 'Enter clinic or location',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Online Consultation'),
                value: online,
                onChanged: (value) => setState(() => online = value),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                title: const Text('Accepts Insurance'),
                value: insurance,
                onChanged: (value) => setState(() => insurance = value),
                contentPadding: EdgeInsets.zero,
              ),
              const Spacer(),
              PrimaryButton(
                'Apply Filters',
                onTap: () => replace(context, SearchResultsScreen(
                  filter: specialty,
                  query: widget.initialQuery,
                  location: locationController.text.trim(),
                  onlineOnly: online,
                  insuranceOnly: insurance,
                )),
              ),
            ],
          ),
        ),
      );
}
