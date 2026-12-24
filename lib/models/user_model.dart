class UserModel {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final String catchPhrase;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.catchPhrase,
  });

  factory UserModel.fromJson(dynamic json) {
    if (json is! Map) {
      return UserModel(
        id: 0,
        name: '',
        username: '',
        email: '',
        phone: '',
        website: '',
        companyName: '',
        catchPhrase: '',
      );
    }

    final company = json['company'];

    return UserModel(
      id: (json['id'] is int)
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      website: json['website']?.toString() ?? '',
      companyName: (company is Map) ? (company['name']?.toString() ?? '') : '',
      catchPhrase: (company is Map) ? (company['catchPhrase']?.toString() ?? '') : '',
    );
  }

  String get photoUrl => 'https://i.pravatar.cc/300?img=$id';
}
