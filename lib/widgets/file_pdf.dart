import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:ngoka_software/models/functions.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/class_manager/pay_manager.dart';

void filePdf(List<Pay> pays,String date) async {
  final pdf = pw.Document();
  final font = await rootBundle.load("fonts/Figtree-Regular.ttf");
  final ttf = pw.Font.ttf(font);
  String dateNow = AllFunction().formatDateTime(DateTime.now());

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat(2270, PdfPageFormat.a4.height),
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          mainAxisSize: pw.MainAxisSize.min,
          children: [
            pw.SizedBox(height: 40),
            pw.Padding(
              padding: const pw.EdgeInsets.only(left: 10),
              child: pw.Text(
                "FEUILLE DE PAIE DU ${date.isEmpty?'':date}",
                style: pw.TextStyle(font: ttf, fontSize: 20),
              ),
            ),
            pw.SizedBox(height: 30),
            pw.Container(
              padding: const pw.EdgeInsets.all(5),
              color: PdfColors.teal,
              child: pw.Row(
                children: [
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 30,
                    child: pw.Text('N°'),
                  ),
                  pw.Container(
                    width: 110,
                    child: pw.Text('Nom'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Matricules'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Date'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Nbre de jrs'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 110,
                    child: pw.Text('Nbre de jrs congé de circonstance'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 100,
                    child: pw.Text('Taux Journalier'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 70,
                    child: pw.Text('Transport journalier'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Taux journalier d\'ancienneté'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Salaire de base mensuel'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 70,
                    child: pw.Text('Logement'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Transport mensuel'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Ancienneté mensuelle'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Congé de circonstance'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Salaire brut'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Brut imposable'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('CNSS employee'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Net imposable'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 60,
                    child: pw.Text('IPR'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 60,
                    child: pw.Text('15aine'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Avance sur salaire'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Net salary'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 60,
                    child: pw.Text('IERE'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('CNSS Employer'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('Total CNSS'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 80,
                    child: pw.Text('INPP'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 70,
                    child: pw.Text('ONEM'),
                  ),
                  pw.Container(
                    alignment: pw.Alignment.center,
                    width: 90,
                    child: pw.Text('Total taxes à payer'),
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
                  return pw.Container(
                    padding: const pw.EdgeInsets.all(5),
                    color: isEven ? PdfColors.white : PdfColors.teal50,
                    child: pw.Column(children: [
                      pw.Row(
                        children: [
                          pw.Container(
                            width: 30,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              (index + 1).toString(),
                            ),
                          ),
                          pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            children: [
                              pw.Container(
                                width: 110,
                                child: pw.Text(
                                  pay.name[0].toUpperCase() +
                                      pay.name.substring(1).toLowerCase(),
                                ),
                              ),
                              pw.Text(
                                pay.lastName,
                                style: pw.TextStyle(font: ttf, fontSize: 11),
                              )
                            ],
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.registrationNumber,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDateTime(pay.date),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.dailyNumber,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 110,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.numberOfDaysOfSpecialLeave,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 100,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.dailyRate,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 70,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.dailyTransport,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction()
                                  .formatDouble(pay.dailySeniorityRate),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction()
                                  .formatDouble(pay.monthlyBasicSalary),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 70,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.accommodation,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.monthlyTransport),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.monthlySeniority),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.leaveOfAbsence),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.grossSalary),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.taxableGross),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.CNSS_employee),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.taxableNet),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 60,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              (double.parse(pay.ipr) / pay.exchangeRate).toString(),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 60,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.advance_15,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.salaryAdvance,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.netSalary),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 60,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              pay.iere,
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.CNSS_employer),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.total_CNSS),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 80,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.inpp),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 70,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.onem),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                          pw.Container(
                            width: 90,
                            alignment: pw.Alignment.center,
                            child: pw.Text(
                              AllFunction().formatDouble(pay.totalTaxesToPay),
                              style: pw.TextStyle(font: ttf, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                      pw.Container(
                        margin: const pw.EdgeInsets.only(left: 0, right: 0,top: 5),
                        height: 0.8,
                        color: PdfColors.grey600,
                      ),
                    ]),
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
  if (kIsWeb) {
    // Web: Télécharger le fichier PDF

    final fileName = '${pays[0].name}_feuille_de_paie.pdf';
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
      final fileName = '${pays[0].name}_feuille_de_paie.pdf';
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
