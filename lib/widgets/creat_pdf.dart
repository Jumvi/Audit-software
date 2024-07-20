import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/class_manager/pay_manager.dart';
import '../models/class_manager/user_manager.dart';
import '../models/functions.dart';

void createPdf(Pay pay, User user) async {
  final pdf = pw.Document();
  String name = pay.name[0].toUpperCase() + pay.name.substring(1).toLowerCase();
  String lastname =
      pay.lastname[0].toUpperCase() + pay.lastname.substring(1).toLowerCase();
  String department = user.department[0].toUpperCase() +
      user.department.substring(1).toLowerCase();
  String number =
      user.number[0].toUpperCase() + user.number.substring(1).toLowerCase();
  String post =
      user.post[0].toUpperCase() + user.post.substring(1).toLowerCase();
  String date = AllFunction().formatDateTime(pay.date);

  final font = await rootBundle.load("fonts/Figtree-Regular.ttf");
  final ttf = pw.Font.ttf(font);

  final image = pw.MemoryImage(
    File(user.imagePath).readAsBytesSync(),
  );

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
                width: 700,
                padding: const pw.EdgeInsets.all(30),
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
                          "Fiche de payement",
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
                    pw.SizedBox(height: 90),
                    pw.Row(
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Row(
                              children: [
                                pw.Text("Nom: "),
                                pw.SizedBox(width: 10),
                                pw.Text(name, style: pw.TextStyle(font: ttf)),
                              ],
                            ),
                            pw.SizedBox(height: 10),
                            pw.Row(
                              children: [
                                pw.Text("Post-Nom: "),
                                pw.SizedBox(width: 10),
                                pw.Text(lastname,
                                    style: pw.TextStyle(font: ttf)),
                              ],
                            ),
                            pw.SizedBox(height: 10),
                            pw.Row(
                              children: [
                                pw.Text("Numéro: "),
                                pw.SizedBox(width: 10),
                                pw.Text(number, style: pw.TextStyle(font: ttf)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 30),
                    pw.Row(
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                children: [
                                  pw.Text("Département: "),
                                  pw.SizedBox(width: 10),
                                  pw.Text(department,
                                      style: pw.TextStyle(font: ttf)),
                                ],
                              ),
                              pw.SizedBox(height: 10),
                              pw.Row(
                                children: [
                                  pw.Text("Post:"),
                                  pw.SizedBox(width: 10),
                                  pw.Text(
                                    post,
                                    style: pw.TextStyle(font: ttf),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 30),
                    pw.Row(
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                children: [
                                  pw.Text("Date: "),
                                  pw.SizedBox(width: 10),
                                  pw.Text(
                                    date,
                                    style: pw.TextStyle(font: ttf),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 30),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.end,
                      children: [
                        pw.Text(
                          "Salaire:",
                          style: pw.TextStyle(
                            font: ttf,
                            fontSize: 20,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.SizedBox(width: 10),
                        pw.Text(
                          "${pay.salary.toString()} \$",
                          style: pw.TextStyle(
                            font: ttf,
                            fontSize: 20,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 50),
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
  final directory = await FilePicker.platform.getDirectoryPath();

  if (directory != null) {
    String folderPath = directory;

    // Enregistrer le fichier PDF dans le dossier de destination
    final fileName = '${pay.name}_paie_${pay.id}.pdf';
    final filePath = '$folderPath/$fileName';

    // Écrire le contenu du fichier PDF ici

    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());
  }
}
