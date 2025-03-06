import 'dart:convert';

class User {
  final int id;
  final String name;
  final String lastName;
  final String number;
  final String imagePath;
  final String stateStatus;


  final String department;
  final String post;
  final String registrationNumber;

  final String dailyRate;
  final String dailyTransport;
  final String accommodation;
  // final String nationality;
  final bool isSign;

  User({
    required this.id,
    required this.name,
    required this.lastName,
    required this.number,
    required this.imagePath,
    required this.stateStatus,
    required this.department,
    required this.post,
    required this.registrationNumber,
    required this.dailyRate,
    required this.dailyTransport,
    required this.accommodation,
    // required this.nationality,
    required this.isSign,
  });

  // Méthode pour convertir un objet User en map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lastName': lastName,
      'number': number,
      'imagePath': imagePath,
      'stateStatus': stateStatus,
      'department': department,
      'post': post,
      'registrationNumber': registrationNumber,
      'dailyRate': dailyRate,
      'dailyTransport': dailyTransport,
      'accommodation': accommodation,
      // 'nationality':nationality,
      'isSign': isSign,
    };
  }

  // Méthode pour créer un objet User à partir d'une map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'] ?? '',
      lastName: map['lastName'] ?? '',
      number: map['number'] ?? '',
      imagePath: map['imagePath'],
      stateStatus: map['stateStatus'] ?? '',
      department: map['department'] ?? '',
      post: map['post'] ?? '',
      registrationNumber: map['registrationNumber'] ?? '',
      dailyRate: map['dailyRate'] ?? '',
      dailyTransport: map['dailyTransport'] ?? '',
      accommodation: map['accommodation'],
      // nationality: map['nationality']??'',
      isSign: map['isSign'] ?? false,
    );
  }

  // Méthode pour convertir un objet User en JSON
  String toJson() => json.encode(toMap());

  // Méthode pour créer un objet User à partir d'une chaîne JSON
  factory User.fromJson(String source) => User.fromMap(json.decode(source));
}
