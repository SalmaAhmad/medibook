import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {
  HttpDoctorApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  Future<List<Doctor>> fetchDoctors() async {
    final response = await _client.get(
      // Uri.parse('https://api.npoint.io/d5efefdc4ac87721263d'),
      Uri.parse(' https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch doctors: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Invalid doctors response');
    }

    return decoded
        .whereType<Map>()
        .map(
          (json) => Doctor.fromJson(
            json.map((key, value) => MapEntry('$key', value)),
          ),
        )
        .toList();
  }
}
