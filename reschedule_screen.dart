import 'package:flutter/material.dart';
import '../../models/appointment.dart';
import '../../state/app_state.dart';
import '../../utils/app_theme.dart';
import '../../utils/date_time_utils.dart';
import '../../utils/navigation.dart';
import '../../widgets/primary_button.dart';
import 'confirm_screen.dart';

class RescheduleScreen extends StatefulWidget {
  final Appointment? appointment;
  const RescheduleScreen({super.key, this.appointment});

  @override
  State<RescheduleScreen> createState() => _RescheduleScreenState();
}

class _RescheduleScreenState extends State<RescheduleScreen> {
  late DateTime selectedDate;
  String? selectedTime;

  // More choices throughout the day. These are demo availability slots.
  final List<String> availableTimes = const [
    '08:00 AM', '08:30 AM', '09:00 AM', '09:30 AM',
    '10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM',
    '12:00 PM', '12:30 PM', '01:00 PM', '01:30 PM',
    '02:00 PM', '02:30 PM', '03:00 PM', '03:30 PM',
    '04:00 PM', '04:30 PM', '05:00 PM', '05:30 PM',
    '06:00 PM', '06:30 PM', '07:00 PM', '07:30 PM',
    '08:00 PM',
  ];

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    final baseDate = widget.appointment?.dateTime ?? today.add(const Duration(days: 1));
    final safeDate = DateTime(baseDate.year, baseDate.month, baseDate.day).isBefore(DateTime(today.year, today.month, today.day))
        ? today
        : baseDate;
    selectedDate = DateTime(safeDate.year, safeDate.month, safeDate.day);
  }

  Future<void> _chooseDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(2100, 12, 31),
      helpText: 'Choose appointment date',
      initialEntryMode: DatePickerEntryMode.calendar,
    );
    if (picked != null) {
      setState(() {
        selectedDate = DateTime(picked.year, picked.month, picked.day);
        selectedTime = null;
      });
    }
  }

  DateTime _combineDateAndTime(DateTime date, String time) {
    final parts = time.split(' ');
    final hm = parts[0].split(':');
    var hour = int.parse(hm[0]);
    final minute = int.parse(hm[1]);
    if (parts[1] == 'PM' && hour != 12) hour += 12;
    if (parts[1] == 'AM' && hour == 12) hour = 0;
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Appointment')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 12),
            InkWell(
              onTap: _chooseDate,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                decoration: BoxDecoration(
                  color: pale,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: purple.withOpacity(0.25)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month, color: purple),
                    const SizedBox(width: 12),
                    Expanded(child: Text(formatLongDate(selectedDate), style: const TextStyle(fontWeight: FontWeight.w600))),
                    const Icon(Icons.edit_calendar, color: purple),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Tap the calendar to choose any future day, month, and year.', style: TextStyle(color: muted, fontSize: 12)),
            const SizedBox(height: 22),
            const Text('Available Times', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: availableTimes.map((time) {
                    final selected = selectedTime == time;
                    final dateTime = _combineDateAndTime(selectedDate, time);
                    final today = DateTime.now();
                    final isPast = dateTime.isBefore(today);
                    final isTaken = AppState.appointments.any((a) =>
                        !identical(a, widget.appointment) &&
                        a.status == AppointmentStatus.upcoming &&
                        a.doctor.name == AppState.selectedDoctor.name &&
                        a.dateTime.isAtSameMomentAs(dateTime));
                    final unavailable = isPast || isTaken;
                    return ChoiceChip(
                      label: Text(time),
                      selected: selected,
                      selectedColor: purple.withOpacity(0.18),
                      disabledColor: Colors.grey.shade200,
                      labelStyle: TextStyle(color: unavailable ? Colors.grey : null),
                      onSelected: unavailable ? null : (_) => setState(() => selectedTime = time),
                    );
                  }).toList(),
                ),
              ),
            ),
            PrimaryButton(
              'Confirm Appointment',
              onTap: selectedTime == null
                  ? () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select an available time')),
                      )
                  : () async {
                      final dateTime = _combineDateAndTime(selectedDate, selectedTime!);
                      if (dateTime.isBefore(DateTime.now())) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please choose a future time.')),
                        );
                        return;
                      }
                      final conflict = AppState.appointments.any((a) =>
                          !identical(a, widget.appointment) &&
                          a.status == AppointmentStatus.upcoming &&
                          a.doctor.name == AppState.selectedDoctor.name &&
                          a.dateTime.isAtSameMomentAs(dateTime));
                      if (conflict) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('This appointment time is already booked.')),
                        );
                        return;
                      }
                      final appointment = widget.appointment ??
                          Appointment(doctor: AppState.selectedDoctor, dateTime: dateTime);
                      if (widget.appointment == null) {
                        appointment.dateTime = dateTime;
                        await AppState.saveAppointment(appointment);
                      } else {
                        await AppState.updateAppointment(appointment, dateTime);
                      }
                      if (!mounted) return;
                      go(context, ConfirmScreen(appointment: appointment));
                    },
            ),
          ],
        ),
      ),
    );
  }
}
