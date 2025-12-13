class QueryModel {
  final String name;
  final String email;
  final String phoneNumber;
  final String query;

  QueryModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.query,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'query': query,
    };
  }
}
