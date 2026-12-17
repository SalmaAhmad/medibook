import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../theme.dart';
import '../models/appointment.dart';
import '../utils/validators.dart';
import 'appointments_screen.dart';

//parameters passed in constructor
class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.doctorId,
    required this.doctorName,
    required this.city,
  });

  final int doctorId;
  final String doctorName;
  final String city;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _patientName = TextEditingController();
  final _phone = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();

  @override
  void dispose() {
    _patientName.dispose();
    _phone.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      _date.text =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      _time.text =
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _confirm() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final scope = ServiceScope.of(context);
    //insert the appointment into the local db
    await scope.store.insert(
      Appointment(
        doctorId: widget.doctorId,
        doctorName: widget.doctorName,
        patientName: _patientName.text.trim(),
        phone: _phone.text.trim(),
        date: _date.text,
        time: _time.text,
        userEmail: scope.auth.currentEmail ?? '',
      ),
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Booking saved')));

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book appointment')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              key: K.bookingDoctorCard,
              child: ListTile(
                leading: const DoctorAvatar(),
                title: Text(widget.doctorName),
                subtitle: Text(widget.city),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.patientName,
              controller: _patientName,
              decoration: const InputDecoration(labelText: 'Patient name'),
              validator: validatePatientName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.phone,
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone'),
              validator: validatePhone,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.date,
              controller: _date,
              readOnly: true,
              decoration: const InputDecoration(labelText: 'Date'),
              validator: validateDate,
              onTap: _pickDate,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: K.time,
              controller: _time,
              readOnly: true,
              decoration: const InputDecoration(labelText: 'Time'),
              validator: validateTime,
              onTap: _pickTime,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: K.confirm,
              onPressed: _confirm,
              child: const Text('Confirm booking'),
            ),
          ],
        ),
      ),
    );
  }
}
