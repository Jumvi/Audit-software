import 'dart:convert';

class Pay {
  final int id;
  final String name;
  final String lastName;
  final String number;
  final String imagePath;
  final String department;
  final String post;
  final String registrationNumber;
  final String numberOfDaysOfSpecialLeave;
  final String dailyRate;
  final String dailyTransport;
  final String accommodation;

  final String dailyNumber;
  final String salaryAdvance;
  final String ipr;
  final String iere;
  final String advance_15;
  final String salaryMonthly;

  final double dailySeniorityRate;
  final double monthlyBasicSalary;
  final double monthlyTransport;
  final double monthlySeniority;
  final double leaveOfAbsence;
  final double grossSalary;
  final double taxableGross;
  final double CNSS_employee;
  final double taxableNet;
  final double netSalary;
  final double CNSS_employer;
  final double total_CNSS;
  final double inpp;
  final double onem;
  final double totalTaxesToPay;

  final double taxableBasis;
  final double extraLegalTranches;
  final double extraLegalTranchesTransport;
  final double extraLegalTranchesFamilyBenefits;
  final double extraLegalTranchesAccomodation;
  final double exchangeRate;
  final double healthcare;
  final double familyBenefit;
  final double bonus;
  final double otherBenefits;
  final double overtimeHours;

  final DateTime date;
  final String devise;

  Pay({
    required this.id,
    required this.name,
    required this.lastName,
    required this.number,
    required this.imagePath,
    required this.department,
    required this.post,
    required this.registrationNumber,
    required this.numberOfDaysOfSpecialLeave,
    required this.dailyRate,
    required this.dailyTransport,
    required this.accommodation,
    required this.dailyNumber,
    required this.salaryAdvance,
    required this.ipr,
    required this.iere,
    required this.advance_15,
    required this.salaryMonthly,
    required this.dailySeniorityRate,
    required this.monthlyBasicSalary,
    required this.monthlyTransport,
    required this.monthlySeniority,
    required this.leaveOfAbsence,
    required this.grossSalary,
    required this.taxableGross,
    required this.CNSS_employee,
    required this.taxableNet,
    required this.netSalary,
    required this.CNSS_employer,
    required this.total_CNSS,
    required this.inpp,
    required this.onem,
    required this.totalTaxesToPay,

    required this.taxableBasis,
    required this.extraLegalTranches,
    required this.extraLegalTranchesTransport,
    required this.extraLegalTranchesFamilyBenefits,
    required this.extraLegalTranchesAccomodation,
    required this.exchangeRate,
    required this.healthcare,
    required this.familyBenefit,
    required this.bonus,
    required this.otherBenefits,
    required this.overtimeHours,

    required this.date,
    required this.devise,
  });

  // Méthode pour convertir un objet Pay en map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'lastName': lastName,
      'number': number,
      'imagePath': imagePath,
      'department': department,
      'post': post,
      'registrationNumber': registrationNumber,
      'numberOfDaysOfSpecialLeave': numberOfDaysOfSpecialLeave,
      'dailyRate': dailyRate,
      'dailyTransport': dailyTransport,
      'accommodation': accommodation,
      'dailyNumber': dailyNumber,
      'salaryAdvance': salaryAdvance,
      'ipr': ipr,
      'iere': iere,
      'advance_15': advance_15,
      'salaryMonthly': salaryMonthly,
      'dailySeniorityRate': dailySeniorityRate,
      'monthlyBasicSalary': monthlyBasicSalary,
      'monthlyTransport': monthlyTransport,
      'monthlySeniority': monthlySeniority,
      'leaveOfAbsence': leaveOfAbsence,
      'grossSalary': grossSalary,
      'taxableGross': taxableGross,
      'CNSS_employee': CNSS_employee,
      'taxableNet': taxableNet,
      'netSalary': netSalary,
      'CNSS_employer': CNSS_employer,
      'total_CNSS': total_CNSS,
      'inpp': inpp,
      'onem': onem,
      'totalTaxesToPay': totalTaxesToPay,

      'taxableBasis': taxableBasis,
      'extraLegalTranches': extraLegalTranches,
      'extraLegalTranchesTransport': extraLegalTranchesTransport,
      'extraLegalTranchesFamilyBenefits': extraLegalTranchesFamilyBenefits,
      'extraLegalTranchesAccomodation': extraLegalTranchesAccomodation,
      'exchangeRate': exchangeRate,
      'healthcare': healthcare,
      'familyBenefit': familyBenefit,
      'bonus': bonus,
      'overtimeHours': overtimeHours,
      'otherBenefits': otherBenefits,
      'date': date.toIso8601String(),
      'devise': devise
    };
  }

  // Méthode pour créer un objet Pay à partir d'une map
  factory Pay.fromMap(Map<String, dynamic> map) {
    return Pay(
      id: map['id'],
      name: map['name'] ?? '',
      lastName: map['lastName'] ?? '',
      number: map['number'] ?? '',
      imagePath: map['imagePath'] ?? '',
      department: map['department'] ?? '',
      post: map['post'] ?? '',
      registrationNumber: map['registrationNumber'] ?? '',
      numberOfDaysOfSpecialLeave: map['numberOfDaysOfSpecialLeave'] ?? '',
      dailyRate: map['dailyRate'] ?? '',
      dailyTransport: map['dailyTransport'] ?? '',
      accommodation: map['accommodation'] ?? '',
      dailyNumber: map['dailyNumber'] ?? '',
      salaryAdvance: map['salaryAdvance'] ?? '',
      ipr: map['ipr'] ?? '',
      iere: map['iere'] ?? '',
      advance_15: map['advance_15'] ?? '',
      salaryMonthly: map['salaryMonthly'] ?? '',
      dailySeniorityRate: map['dailySeniorityRate'] ?? 0.0,
      monthlyBasicSalary: map['monthlyBasicSalary'] ?? 0.0,
      monthlyTransport: map['monthlyTransport'] ?? 0.0,
      monthlySeniority: map['monthlySeniority'] ?? 0.0,
      leaveOfAbsence: map['leaveOfAbsence'] ?? 0.0,
      grossSalary: map['grossSalary'] ?? 0.0,
      taxableGross: map['taxableGross'] ?? 0.0,
      CNSS_employee: map['CNSS_employee'] ?? 0.0,
      taxableNet: map['taxableNet'] ?? 0.0,
      netSalary: map['netSalary'] ?? 0.0,
      CNSS_employer: map['CNSS_employer'] ?? 0.0,
      total_CNSS: map['total_CNSS'] ?? 0.0,
      inpp: map['inpp'] ?? 0.0,
      onem: map['onem'] ?? 0.0,
      totalTaxesToPay: map['totalTaxesToPay'] ?? 0.0,
      taxableBasis: map['taxableBasis'] ?? 0.0,
      extraLegalTranches: map['extraLegalTranches'] ?? 0.0,
      extraLegalTranchesAccomodation:
      map['extraLegalTranchesAccomodation'] ?? 0.0,
      extraLegalTranchesFamilyBenefits:
      map['extraLegalTranchesFamilyBenefits'] ?? 0.0,
      extraLegalTranchesTransport: map['extraLegalTranchesTransport'] ?? 0.0,
      healthcare: map['healthcare'] ?? 0.0,
      familyBenefit: map['familyBenefit'] ?? 0.0,
      bonus: map['bonus'] ?? 0.0,
      otherBenefits: map['otherBenefits'] ?? 0.0,
      overtimeHours: map['overtimeHours'] ?? 0.0,
      exchangeRate: map['exchangeRate'] ?? 0.0,
      date: DateTime.parse(map['date']),
      devise: map['devise'] ?? 'CDF',
    );
  }

  // Méthode pour convertir un objet Pay en JSON
  String toJson() => json.encode(toMap());

  // Méthode pour créer un objet Pay à partir d'une chaîne JSON
  factory Pay.fromJson(String source) => Pay.fromMap(json.decode(source));
}
