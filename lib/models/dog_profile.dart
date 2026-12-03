class DogProfile {
  const DogProfile({
    this.id,
    required this.ownerId,
    required this.name,
    this.breed,
    this.birthDate,
    this.sex,
    this.weightKg,
    this.size,
    this.isSterilised,
    this.avatarUrl,
    this.bio,
    this.createdAt,
  });

  final String? id;
  final String ownerId;
  final String name;
  final String? breed;
  final DateTime? birthDate;
  final String? sex;
  final double? weightKg;
  final String? size;
  final bool? isSterilised;
  final String? avatarUrl;
  final String? bio;
  final DateTime? createdAt;

  factory DogProfile.fromJson(Map<String, dynamic> json) {
    return DogProfile(
      id: json['id'] as String?,
      ownerId: json['owner_id'] as String,
      name: json['name'] as String,
      breed: json['breed'] as String?,
      birthDate: _dateFromJson(json['birth_date']),
      sex: json['sex'] as String?,
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      size: json['size'] as String?,
      isSterilised: json['is_sterilised'] as bool?,
      avatarUrl: json['avatar_url'] as String?,
      bio: json['bio'] as String?,
      createdAt: _dateFromJson(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'owner_id': ownerId,
      'name': name,
      'breed': breed,
      'birth_date': _dateOnly(birthDate),
      'sex': sex,
      'weight_kg': weightKg,
      'size': size,
      'is_sterilised': isSterilised,
      'avatar_url': avatarUrl,
      'bio': bio,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }

  static DateTime? _dateFromJson(Object? value) {
    if (value is! String) return null;
    return DateTime.tryParse(value);
  }

  static String? _dateOnly(DateTime? value) {
    if (value == null) return null;
    final year = value.year.toString().padLeft(4, '0');
    final month = value.month.toString().padLeft(2, '0');
    final day = value.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }
}
