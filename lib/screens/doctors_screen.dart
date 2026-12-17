import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  List<Doctor>? _doctors;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final doctors = await ServiceScope.of(context).api.fetchDoctors();
      if (mounted) setState(() => _doctors = doctors);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _logout() async {
    await ServiceScope.of(context).auth.signOut();
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ServiceScope.of(context).auth;
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, ${auth.currentEmail ?? ''}', key: K.greeting),
        actions: [
          IconButton(
            key: K.openAppointments,
            icon: const Icon(Icons.calendar_month),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
            ),
          ),
          IconButton(
            key: K.logout,
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: _error != null
          ? Text(key: K.doctorsError, 'Failed to load doctors')
          : _doctors == null
          ? const Center(
              child: CircularProgressIndicator(key: K.doctorsLoading),
            )
          : ListView(
              children: _doctors!
                  .map(
                    (doctor) => Card(
                      key: K.doctorCard(doctor.id),
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BookingScreen(
                              doctorId: doctor.id,
                              doctorName: doctor.name,
                              city: doctor.city,
                            ),
                          ),
                        ),
                        child: ListTile(
                          title: Text(doctor.name),
                          subtitle: Text('${doctor.city}\n${doctor.phone}'),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
