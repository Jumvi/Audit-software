import 'dart:convert';

class Pay {
  final int id;
  final String name;
  final String lastname;
  final String hourlyRate;
  final String hours;
  final double salary;
  final DateTime date;

  Pay({
    required this.id,
    required this.name,
    required this.lastname,
    required this.hourlyRate,
    required this.hours,
    required this.salary,
    required this.date,
  });

  // Méthode pour convertir un objet Pay en map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lastname': lastname,
      'hourlyRate': hourlyRate,
      'hours': hours,
      'salary': salary,
      'date': date.toIso8601String(),
    };
  }

  // Méthode pour créer un objet Pay à partir d'une map
  factory Pay.fromMap(Map<String, dynamic> map) {
    return Pay(
      id: map['id'],
      name: map['name'] ?? '',
      lastname: map['lastname'] ?? '',
      hourlyRate: map['hourlyRate'] ?? '',
      hours: map['hours'] ?? '',
      salary: map['salary']?.toDouble() ?? 0.0,
      date: DateTime.parse(map['date']),
    );
  }

  // Méthode pour convertir un objet Pay en JSON
  String toJson() => json.encode(toMap());

  // Méthode pour créer un objet Pay à partir d'une chaîne JSON
  factory Pay.fromJson(String source) => Pay.fromMap(json.decode(source));
}