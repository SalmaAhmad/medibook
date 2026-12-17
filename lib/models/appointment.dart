class Appointment {
  const Appointment({
    this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.phone,
    required this.date,
    required this.time,
    required this.userEmail,
  });

  final int? id;
  final int doctorId;
  final String doctorName;
  final String patientName;
  final String phone;
  final String date;
  final String time;
  final String userEmail;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'patientName': patientName,
      'phone': phone,
      'date': date,
      'time': time,
      'userEmail': userEmail,
    };
  }

  factory Appointment.fromMap(Map<String, Object?> map) {
    int? id;
    final rawId = map['id'];
    if (rawId is int) {
      id = rawId;
    } else if (rawId != null) {
      id = int.tryParse('$rawId');
    }

    int doctorId;
    final rawDoctorId = map['doctorId'] ?? map['doctor_id'];
    if (rawDoctorId is int) {
      doctorId = rawDoctorId;
    } else {
      doctorId = int.tryParse('$rawDoctorId') ?? 0;
    }

    String value(Object? field) => field == null ? '' : '$field';

    return Appointment(
      id: id,
      doctorId: doctorId,
      doctorName: value(map['doctorName'] ?? map['doctor_name']),
      patientName: value(map['patientName'] ?? map['patient_name']),
      phone: value(map['phone']),
      date: value(map['date']),
      time: value(map['time']),
      userEmail: value(map['userEmail'] ?? map['user_email']),
    );
  }
}
