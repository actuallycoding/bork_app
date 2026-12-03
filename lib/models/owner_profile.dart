class OwnerProfile {
  const OwnerProfile({
    required this.id,
    required this.displayName,
    this.avatarUrl,
    this.neighbourhood,
    this.bio,
    this.createdAt,
  });

  final String id;
  final String displayName;
  final String? avatarUrl;
  final String? neighbourhood;
  final String? bio;
  final DateTime? createdAt;

  factory OwnerProfile.fromJson(Map<String, dynamic> json) {
    final createdAtValue = json['created_at'];
    return OwnerProfile(
      id: json['id'] as String,
      displayName: json['display_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      neighbourhood: json['neighbourhood'] as String?,
      bio: json['bio'] as String?,
      createdAt:
          createdAtValue is String ? DateTime.tryParse(createdAtValue) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'neighbourhood': neighbourhood,
      'bio': bio,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }
}
