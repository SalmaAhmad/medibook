import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../theme.dart';
import '../models/doctor.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

//stateful because of api list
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
    if (_error != null) setState(() => _error = null);
    try {
      // await Future.delayed(const Duration(seconds: 5));
      // if (!mounted) return;
      final doctors = await ServiceScope.of(context).api.fetchDoctors();
      if (mounted) setState(() => _doctors = doctors);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _logout() async {
    await ServiceScope.of(context).auth.signOut();

    if (!mounted) return;

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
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
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      onPressed: _load,
                      child: const Text('Retry'),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Failed to load doctors',
                      key: K.doctorsError,
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),
            )
          : _doctors == null
          ? const Center(
              child: CircularProgressIndicator(key: K.doctorsLoading),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _doctors!.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final doctor = _doctors![index];
                return Card(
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
                      leading: const DoctorAvatar(),
                      isThreeLine: true,
                      title: Text(doctor.name),
                      subtitle: Text('${doctor.city}\n${doctor.phone}'),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
