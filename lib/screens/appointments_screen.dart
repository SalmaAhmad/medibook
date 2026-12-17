import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../theme.dart';
import '../models/appointment.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class AppoiintmentsScreen extends AppointmentsScreen {
  const AppoiintmentsScreen({super.key});
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  List<Appointment>? _appointments;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final scope = ServiceScope.of(context);
    final userEmail = scope.auth.currentEmail;
    final appointments = await scope.store.getAll();
    if (mounted) {
      setState(
        () => _appointments = appointments
            .where((appointment) => appointment.userEmail == userEmail)
            .toList(),
      );
    }
  }

  Future<void> _delete(Appointment appointment) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete booking'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && appointment.id != null) {
      await ServiceScope.of(context).store.delete(appointment.id!);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appointments = _appointments
        ?.where((appointment) => appointment.id != null)
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('My appointments')),
      body: appointments == null
          ? const Center(child: CircularProgressIndicator())
          : appointments.isEmpty
          ? const Center(
              child: Text('No bookings yet.', key: K.emptyAppointments),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: appointments.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final appointment = appointments[index];
                return Card(
                  key: K.appointmentCard(appointment.id!),
                  child: ListTile(
                    leading: const DoctorAvatar(),
                    isThreeLine: true,
                    title: Text(appointment.doctorName),
                    subtitle: Text(
                      '${appointment.patientName}\n'
                      '${appointment.date} ${appointment.time}',
                    ),
                    trailing: IconButton(
                      key: K.appointmentDelete(appointment.id!),
                      icon: const Icon(Icons.delete),
                      onPressed: () => _delete(appointment),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
