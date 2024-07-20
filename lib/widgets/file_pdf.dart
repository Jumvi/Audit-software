import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:ngoka_software/models/functions.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/class_manager/pay_manager.dart';
import '../models/class_manager/user_manager.dart';

void filePdf(List<Pay> pays, User user) async {
  final pdf = pw.Document();
  final font = await rootBundle.load("fonts/Figtree-Regular.ttf");
  final ttf = pw.Font.ttf(font);
  String dateNow = AllFunction().formatDateTime(DateTime.now());

  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.only(left: 10),
              child: pw.Text(
                "Bulletin de paie",
                style: pw.TextStyle(font: ttf, fontSize: 20),
              ),
            ),
            pw.SizedBox(height: 40),
            pw.Container(
              color: PdfColors.teal,
              child: pw.Row(
                children: [
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 30,
                    child: pw.Text('N°',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                  pw.SizedBox(
                    width: 90,
                    child: pw.Text('Nom',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                  pw.SizedBox(
                    width: 80,
                    child: pw.Text('Taux horaire',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                  pw.SizedBox(
                    width: 100,
                    child: pw.Text('Heure de service',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                  pw.SizedBox(
                    width: 70,
                    child: pw.Text('Salaire',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                  pw.SizedBox(
                    width: 100,
                    child: pw.Text('Date',
                        style: const pw.TextStyle(color: PdfColors.white)),
                  ),
                ],
              ),
            ),
            pw.Expanded(
              child: pw.ListView.builder(
                itemCount: pays.length,
                itemBuilder: (context, index) {
                  final pay = pays[index];
                  bool isEven = index % 2 == 0;
                  String date = AllFunction().formatDateTime(pay.date);
                  return pw.Container(
                    color: isEven ? PdfColors.white : PdfColors.teal50,
                    child: pw.Column(
                      children: [
                        pw.Row(
                          children: [
                            pw.Container(
                              alignment: pw.Alignment.center,
                              width: 30,
                              child: pw.Text((index + 1).toString()),
                            ),
                            pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              mainAxisAlignment: pw.MainAxisAlignment.start,
                              children: [
                                pw.SizedBox(
                                  width: 90,
                                  child: pw.Text(pay.name[0].toUpperCase() +
                                      pay.name.substring(1).toLowerCase()),
                                ),
                                pw.Text(
                                  pay.lastname,
                                  style: const pw.TextStyle(
                                    color: PdfColors.grey,
                                  ),
                                ),
                              ],
                            ),
                            pw.SizedBox(
                              width: 80,
                              child: pw.Text("${pay.hourlyRate} \$/h"),
                            ),
                            pw.SizedBox(
                              width: 100,
                              child: pw.Text("${pay.hours} h"),
                            ),
                            pw.SizedBox(
                              width: 70,
                              child: pw.Text("${pay.salary} \$"),
                            ),
                            pw.SizedBox(
                              width: 100,
                              child: pw.Text(date),
                            ),
                          ],
                        ),
                        pw.Container(
                          margin: const pw.EdgeInsets.only(left: 0, right: 0),
                          height: 0.8,
                          color: PdfColors.grey600,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            pw.SizedBox(height: 40),
            pw.Row(mainAxisAlignment: pw.MainAxisAlignment.end, children: [
              pw.Padding(
                padding: const pw.EdgeInsets.only(right: 10),
                child: pw.Text(
                  "Date: $dateNow",
                  style: pw.TextStyle(font: ttf),
                ),
              ),
            ]),
          ],
        );
      },
    ),
  );

  // Fonction pour obtenir le chemin du dossier parent
  final directory = await FilePicker.platform.getDirectoryPath();

  if (directory != null) {
    String folderPath = directory;

    // Enregistrer le fichier PDF dans le dossier de destination
    final fileName = '${pays[0].name}_bulletin.pdf';
    final filePath = '$folderPath/$fileName';

    // Écrire le contenu du fichier PDF ici

    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());
  }
}
