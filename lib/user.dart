class User {
  final int id;
  final String fullName;
  final String companyName;
  final String email;

  User({required this.id, required this.fullName, required this.companyName,required this.email});

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      fullName: map['full_name'],
      companyName: map['company_name'],
      email: map['email'],
    );
  }
}
