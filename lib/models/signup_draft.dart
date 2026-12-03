class SignupDraft {
  const SignupDraft({
    this.ownerDisplayName = '',
    this.dogName = '',
    this.breed,
    this.birthDate,
    this.sex,
    this.weightKg,
    this.size,
    this.isSterilised,
  });

  final String ownerDisplayName;
  final String dogName;
  final String? breed;
  final DateTime? birthDate;
  final String? sex;
  final double? weightKg;
  final String? size;
  final bool? isSterilised;

  SignupDraft copyWith({
    String? ownerDisplayName,
    String? dogName,
    String? breed,
    DateTime? birthDate,
    String? sex,
    double? weightKg,
    String? size,
    bool? isSterilised,
  }) {
    return SignupDraft(
      ownerDisplayName: ownerDisplayName ?? this.ownerDisplayName,
      dogName: dogName ?? this.dogName,
      breed: breed ?? this.breed,
      birthDate: birthDate ?? this.birthDate,
      sex: sex ?? this.sex,
      weightKg: weightKg ?? this.weightKg,
      size: size ?? this.size,
      isSterilised: isSterilised ?? this.isSterilised,
    );
  }

  factory SignupDraft.fromJson(Map<String, dynamic> json) {
    final birthDateValue = json['birth_date'];
    return SignupDraft(
      ownerDisplayName: json['owner_display_name'] as String? ?? '',
      dogName: json['dog_name'] as String? ?? '',
      breed: json['breed'] as String?,
      birthDate:
          birthDateValue is String ? DateTime.tryParse(birthDateValue) : null,
      sex: json['sex'] as String?,
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      size: json['size'] as String?,
      isSterilised: json['is_sterilised'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'owner_display_name': ownerDisplayName,
      'dog_name': dogName,
      'breed': breed,
      'birth_date': birthDate?.toIso8601String(),
      'sex': sex,
      'weight_kg': weightKg,
      'size': size,
      'is_sterilised': isSterilised,
    };
  }
}
