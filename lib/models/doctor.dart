class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.city,
    required this.phone,
  });

  final int id;
  final String name;
  final String city;
  final String phone;

  factory Doctor.fromJson(Map<String, dynamic> json) {
    final address = json['address'];
    final city = address is Map<String, dynamic>
        ? address['city'] as String? ?? ''
        : '';

    return Doctor(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse('${json['id']}') ?? 0,
      name: '${json['name'] ?? ''}',
      city: city,
      phone: '${json['phone'] ?? ''}',
    );
  }
}
