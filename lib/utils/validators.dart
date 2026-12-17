import '../variant.dart';

String? validatePatientName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter a phone number';
  }

  final phone = value.trim();
  const dartDefinePrefix = String.fromEnvironment(
    'PHONE_PREFIX',
    defaultValue: '',
  );
  final prefix = dartDefinePrefix.isEmpty ? phonePrefix : dartDefinePrefix;

  if (!RegExp(r'^01[0-9]{9}$').hasMatch(phone) || !phone.startsWith(prefix)) {
    return 'Enter a valid phone number';
  }
  return null;
}

String? validateDate(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Choose a date';
  }

  final date = value.trim();
  if (!RegExp(r'^\\d{4}-\\d{2}-\\d{2}$').hasMatch(date)) {
    return 'Choose a valid date';
  }

  final parsed = DateTime.tryParse(date);
  if (parsed == null ||
      parsed.year.toString().padLeft(4, '0') != date.substring(0, 4) ||
      parsed.month.toString().padLeft(2, '0') != date.substring(5, 7) ||
      parsed.day.toString().padLeft(2, '0') != date.substring(8, 10)) {
    return 'Choose a valid date';
  }
  return null;
}

String? validateTime(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Choose a time';
  }

  if (!RegExp(r'^([01][0-9]|2[0-3]):[0-5][0-9]$').hasMatch(value.trim())) {
    return 'Choose a valid time';
  }
  return null;
}
