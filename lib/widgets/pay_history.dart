import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/creat_pdf.dart';
import 'package:ngoka_software/widgets/file_pdf.dart';
import 'package:ngoka_software/widgets/lign.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:ngoka_software/widgets/variables.dart';
import 'package:provider/provider.dart';

import '../models/class_manager/pay_manager.dart';
import '../models/class_manager/user_manager.dart';
import '../models/functions.dart';
import '../models/preferences_manager/ProviderManager.dart';

Widget historyPage(BuildContext context, List<Pay> pays, User user,
    AnimationController controller) {
  return Consumer<ProviderManager>(builder: (context, providerManager, child) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: BoldText(text: "FEUILLE DE PAIE"),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      filePdf(pays,'');
                    },
                    child: Container(
                      padding: const EdgeInsets.only(
                          left: 10, top: 5, right: 10, bottom: 5),
                      decoration: BoxDecoration(
                        borderRadius: borderRadius_3,
                        border: Border.all(
                          width: 0.5,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      child: Row(
                        children: [
                          SmolText(
                            text: "Télécharger un PDF",
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          sizedBox3,
                          Icon(
                            CupertinoIcons.doc_text_fill,
                            color: Theme.of(context).colorScheme.primary,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  sizedBox2,
                  IconButton(
                    onPressed: () {
                      controller.reverse();
                      providerManager.isShow = false;
                    },
                    icon: const Icon(
                      CupertinoIcons.xmark,
                      size: 20,
                    ),
                  ),
                ],
              )
            ],
          ),
          sizedBox,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: Theme.of(context).colorScheme.inversePrimary,
                  child: Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        width: MediaQuery.of(context).size.width * 0.04,
                        child: SmolText(
                          text: 'N°',
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.1,
                        child: SmolText(
                          text: 'Nom',
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Matricules',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Date',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Nbre de jrs',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Nbre de jrs congé de circonstance',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Taux Journalier',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.05,
                        child: SmolText(
                          text: 'Transport journalier',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Taux journalier d\'ancienneté',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Salaire de base mensuel',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.05,
                        child: SmolText(
                          text: 'Logement',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Transport mensuel',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Ancienneté mensuelle',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Congé de circonstance',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Salaire brut',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Brut imposable',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'CNSS employee',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Net imposable',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.04,
                        child: SmolText(
                          text: 'IPR',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.04,
                        child: SmolText(
                          text: '15aine',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Avance sur salaire',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'Net salary',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.04,
                        child: SmolText(
                          text: 'IERE',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.07,
                        child: SmolText(
                          text: 'CNSS Employer',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'Total CNSS',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'INPP',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.06,
                        child: SmolText(
                          text: 'ONEM',
                          color: Theme.of(context).colorScheme.onSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.16,
                        child: SmolText(
                          text: 'Total taxes à payer',
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: List.generate(pays.length, (index) {
                    final pay = pays[index];
                    bool isEven = index % 2 == 0;
                    return Container(
                      color: !isEven
                          ? Theme.of(context)
                              .colorScheme
                              .inversePrimary
                              .withOpacity(0.2)
                          : null,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Container(
                                alignment: Alignment.center,
                                width: MediaQuery.of(context).size.width * 0.04,
                                child: SmolText(
                                  text: (index + 1).toString(),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.1,
                                    child: SmolText(
                                      text: pay.name[0].toUpperCase() +
                                          pay.name.substring(1).toLowerCase(),
                                    ),
                                  ),
                                  SmolText(
                                    text: pay.lastName,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSecondary
                                        .withOpacity(0.7),
                                  )
                                ],
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: pay.registrationNumber,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction().formatDateTime(pay.date),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: pay.dailyNumber,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: pay.numberOfDaysOfSpecialLeave,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: pay.dailyRate,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.05,
                                child: SmolText(
                                  text: pay.dailyTransport,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.dailySeniorityRate),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.monthlyBasicSalary),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.05,
                                child: SmolText(
                                  text: pay.accommodation,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.monthlyTransport),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.monthlySeniority),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.leaveOfAbsence),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.grossSalary),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.taxableGross),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.CNSS_employee),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.taxableNet),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.04,
                                child: SmolText(
                                  text: pay.ipr,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.04,
                                child: SmolText(
                                  text: pay.advance_15,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: pay.salaryAdvance,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text:
                                      AllFunction().formatDouble(pay.netSalary),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.04,
                                child: SmolText(
                                  text: pay.iere,
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.07,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.CNSS_employer),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.total_CNSS),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction().formatDouble(pay.inpp),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.06,
                                child: SmolText(
                                  text: AllFunction().formatDouble(pay.onem),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.1,
                                child: SmolText(
                                  text: AllFunction()
                                      .formatDouble(pay.totalTaxesToPay),
                                  color:
                                      Theme.of(context).colorScheme.onSecondary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.only(right: 20),
                                child: GestureDetector(
                                  onTap: () {
                                    createPdf(pay, user);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(
                                        left: 10, top: 5, right: 10, bottom: 5),
                                    decoration: BoxDecoration(
                                      borderRadius: borderRadius_3,
                                      border: Border.all(
                                        width: 0.5,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                    ),
                                    child: SmolText(
                                      text: "Exporter PDF",
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      size: 12,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Lign(indent: 0, endIndent: 0)
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  });
}
