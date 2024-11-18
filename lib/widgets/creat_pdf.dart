import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/class_manager/pay_manager.dart';
import '../models/class_manager/user_manager.dart';
import '../models/functions.dart';

void createPdf(Pay pay, User user) async {
  final pdf = pw.Document();
  String name = pay.name[0].toUpperCase() + pay.name.substring(1).toLowerCase();
  String lastname =
      pay.lastName[0].toUpperCase() + pay.lastName.substring(1).toLowerCase();
  String department = user.department[0].toUpperCase() +
      user.department.substring(1).toLowerCase();
  String registrationNumber = user.registrationNumber;
  String post =
      user.post[0].toUpperCase() + user.post.substring(1).toLowerCase();

  String dailyNumber = pay.dailyNumber;
  String dailyRate = pay.dailyRate;
  String salaryMonthly = AllFunction().formatDouble(pay.monthlyBasicSalary);
  String dailySeniorityRate =
      AllFunction().formatDouble(pay.dailySeniorityRate);
  String monthlySeniority = AllFunction().formatDouble(pay.monthlySeniority);

  String numberOfDaysOfSpecialLeave = pay.numberOfDaysOfSpecialLeave;
  String leaveOfAbsence = AllFunction().formatDouble(pay.leaveOfAbsence);
  String dailyTransport = pay.dailyTransport;
  String monthlyTransport = AllFunction().formatDouble(pay.monthlyTransport);
  String accommodation = pay.accommodation;

  String grossSalary = AllFunction().formatDouble(pay.grossSalary);

  String advance_15 = pay.advance_15;
  String salaryAdvance = pay.salaryAdvance;
  String CNSS = AllFunction().formatDouble(pay.CNSS_employee);
  String IPR = pay.ipr;

  String totalTax = AllFunction().formatDouble(double.parse(advance_15) +
      double.parse(salaryAdvance) +
      double.parse(CNSS) +
      double.parse(IPR));
  String netSalary = AllFunction().formatDouble(pay.netSalary);

  String date = AllFunction().formatDateTime(pay.date);

  final font = await rootBundle.load("fonts/Figtree-Regular.ttf");
  final ttf = pw.Font.ttf(font);

  final image = pw.MemoryImage(AllFunction().stringToUint8List(user.imagePath));

  final signatureImage = pw.MemoryImage(
    (await rootBundle.load(
            user.isSign ? 'assets/sign_true.png' : 'assets/sign_false.png'))
        .buffer
        .asUint8List(),
  );

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Center(
          child: pw.Stack(
            alignment: pw.Alignment.center,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  borderRadius: pw.BorderRadius.circular(10),
                  border: pw.Border.all(
                    width: 0.5,
                    color: PdfColors.teal,
                  ),
                  boxShadow: const [
                    pw.BoxShadow(
                      color: PdfColors.grey,
                      spreadRadius: -5,
                      blurRadius: 15,
                      offset: PdfPoint(0, 5),
                    )
                  ],
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.center,
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.center,
                      children: [
                        pw.Text(
                          "BULLETIN DE PAIE DU $date",
                          style: pw.TextStyle(font: ttf, fontSize: 20),
                        ),
                        pw.Column(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          children: [
                            pw.ClipOval(
                              child: pw.Container(
                                width: 100,
                                height: 100,
                                color: PdfColors.grey,
                                child: image != null
                                    ? pw.Image(image, fit: pw.BoxFit.cover)
                                    : pw.Center(
                                        child: pw.Text(
                                          "No Image",
                                          style: pw.TextStyle(font: ttf),
                                        ),
                                      ),
                              ),
                            ),
                            pw.Text("Profil", style: pw.TextStyle(font: ttf)),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 50),
                    pw.Container(
                      padding:
                          const pw.EdgeInsets.only(left: 5, top: 3, bottom: 3),
                      color: PdfColors.teal100,
                      child: pw.Row(children: [
                        pw.Text("IDENTITE"),
                      ]),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(left: 5, right: 5),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text("NOM & POSTNOMS ",
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                              pw.Text("$name $lastname",
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text("GRADE ",
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                              pw.Text(post,
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text("MATRICULE",
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                              pw.Text(registrationNumber,
                                  style: pw.TextStyle(font: ttf, fontSize: 11)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(
                          left: 5, top: 3, bottom: 3, right: 5),
                      color: PdfColors.teal100,
                      child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.SizedBox(
                              width: 150,
                              child: pw.Text("RUBRIQUES"),
                            ),
                            pw.SizedBox(
                              width: 110,
                              child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text("NOMBRE DE JOUR")
                                  ]),
                            ),
                            pw.SizedBox(
                              width: 110,
                              child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text("TAUX DU JOUR")
                                  ]),
                            ),
                            pw.SizedBox(
                              width: 80,
                              child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [pw.SizedBox(), pw.Text("TOTAL")]),
                            ),
                          ]),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(left: 5, right: 5),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                  "SALAIRE DE BASE",
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                ),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        dailyNumber,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text(
                                      dailyRate,
                                      style:
                                          pw.TextStyle(font: ttf, fontSize: 11),
                                    )
                                  ],
                                ),
                              ),
                              pw.SizedBox(
                                width: 80,
                                child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text(
                                      salaryMonthly,
                                      style:
                                          pw.TextStyle(font: ttf, fontSize: 11),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                  "PRIMES D'ANCIENNETE",
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                ),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        dailyNumber,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        dailySeniorityRate,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 80,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        monthlySeniority,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                  "CONGE DE CIRCONSTANCE",
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                ),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        numberOfDaysOfSpecialLeave,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        leaveOfAbsence,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 80,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        leaveOfAbsence,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                            ],
                          ),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                  "TRANSPORT",
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                ),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        dailyNumber,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text(
                                      dailyTransport,
                                      style:
                                          pw.TextStyle(font: ttf, fontSize: 11),
                                    )
                                  ],
                                ),
                              ),
                              pw.SizedBox(
                                width: 80,
                                child: pw.Row(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.spaceBetween,
                                    children: [
                                      pw.SizedBox(),
                                      pw.Text(
                                        monthlyTransport,
                                        style: pw.TextStyle(
                                            font: ttf, fontSize: 11),
                                      )
                                    ]),
                              ),
                            ],
                          ),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.SizedBox(
                                width: 150,
                                child: pw.Text(
                                  "LOGEMENT",
                                  style: pw.TextStyle(font: ttf, fontSize: 11),
                                ),
                              ),
                              pw.SizedBox(
                                width: 110,
                                child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text(
                                      '-',
                                      style:
                                          pw.TextStyle(font: ttf, fontSize: 11),
                                    )
                                  ],
                                ),
                              ),
                              pw.SizedBox(
                                  width: 110,
                                  child: pw.Row(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.spaceBetween,
                                      children: [
                                        pw.SizedBox(),
                                        pw.Text(
                                          '-',
                                          style: pw.TextStyle(
                                              font: ttf, fontSize: 11),
                                        )
                                      ])),
                              pw.SizedBox(
                                width: 80,
                                child: pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  children: [
                                    pw.SizedBox(),
                                    pw.Text(
                                      accommodation,
                                      style:
                                          pw.TextStyle(font: ttf, fontSize: 11),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(
                          left: 5, top: 3, bottom: 3, right: 5),
                      color: PdfColors.teal,
                      child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text("SALAIRE BRUT"),
                            pw.Text(
                              grossSalary,
                              style: pw.TextStyle(font: ttf),
                            )
                          ]),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      padding:
                          const pw.EdgeInsets.only(left: 5, top: 3, bottom: 3),
                      color: PdfColors.teal100,
                      child: pw.Row(children: [
                        pw.Text("RETENUES"),
                      ]),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(left: 5, right: 5),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "QUINZAINE",
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              ),
                              pw.Text(
                                advance_15,
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              )
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "AVANCE SUR SALAIRE",
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              ),
                              pw.Text(
                                salaryAdvance,
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              )
                            ],
                          ),
                          pw.SizedBox(height: 3),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "CNSS",
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              ),
                              pw.Text(
                                CNSS,
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              )
                            ],
                          ),
                          pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text(
                                "IPR",
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              ),
                              pw.Text(
                                IPR,
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      padding: const pw.EdgeInsets.only(
                          left: 5, top: 3, bottom: 3, right: 5),
                      color: PdfColors.teal,
                      child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text("TOTAL RETENUES"),
                            pw.Text(
                              totalTax,
                              style: pw.TextStyle(font: ttf),
                            )
                          ]),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Container(
                      color: PdfColors.teal,
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Container(
                            padding: const pw.EdgeInsets.only(
                                left: 5, top: 3, bottom: 3, right: 5),
                            width: 150,
                            color: PdfColors.teal,
                            child: pw.Text("SALAIRE NET"),
                          ),
                          pw.Expanded(
                            child: pw.Container(
                              padding: const pw.EdgeInsets.only(
                                  left: 5, top: 3, bottom: 3, right: 5),
                              color: PdfColors.teal100,
                              child: pw.Row(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Container(
                                    alignment: pw.Alignment.center,
                                    width: 220,
                                    child: pw.Text(
                                      pay.devise,
                                      style: pw.TextStyle(font: ttf),
                                    ),
                                  ),
                                  pw.Text(
                                    netSalary,
                                    style: pw.TextStyle(font: ttf),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 30),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Container(
                            alignment: pw.Alignment.center,
                            width: 80,
                            child: pw.Text(
                              "Signature",
                              style: pw.TextStyle(font: ttf),
                            ),
                          ),
                        ]),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.end,
                        children: [
                          pw.Container(
                            width: 80,
                            child: pw.Image(signatureImage),
                          ),
                        ]),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

// Fonction pour obtenir le chemin du dossier parent
  if (kIsWeb) {
    // Web: Télécharger le fichier PDF

    final fileName = '${pay.name}_paie_${pay.id}.pdf';
    Uint8List pdfBytes = await pdf.save();

    await FileSaver.instance.saveFile(
      name: fileName,
      bytes: pdfBytes,
      ext: "pdf",
      mimeType: MimeType.pdf,
    );
  } else {
    // Mobile/Desktop: Sélectionner un répertoire et sauvegarder le fichier
    final directory = await FilePicker.platform.getDirectoryPath();

    if (directory != null) {
      String folderPath = directory;
      final fileName = '${pay.name}_paie_${pay.id}.pdf';
      final filePath = '$folderPath/$fileName';

      // Écrire le contenu du fichier PDF
      final file = File(filePath);
      await file.writeAsBytes(await pdf.save());
    } else {
      // Gestion du cas où aucun répertoire n'est sélectionné
      print('Aucun répertoire sélectionné.');
    }
  }
}
