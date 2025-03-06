import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/creat_pdf.dart';
import 'package:ngoka_software/widgets/file_pdf.dart';
import 'package:ngoka_software/widgets/lign.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:ngoka_software/widgets/tab_title_container.dart';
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
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TabTitleContainer(
                          width: 40,
                          child: SmolText(
                            text: 'N°',
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 120,
                          child: SmolText(
                            text: 'Nom',
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 120,
                          child: SmolText(
                            text: 'Matricules',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 120,
                          child: SmolText(
                            text: 'Date',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 160,
                          child: SmolText(
                            text: 'Nombre des jours prestés',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 90,
                          child: SmolText(
                            text: 'Taux Journalier',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),

                        // Base Imposables
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 140,
                          child: SmolText(
                            text: 'Salaire de base mensuel',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 120,
                          child: SmolText(
                            text: 'Prime',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 130,
                          child: SmolText(
                            text: 'Heures supplémentaires',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 130,
                          child: SmolText(
                            text: 'Autres avantages',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 120,
                          child: SmolText(
                            text: 'Congé de circonstance',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 190,
                          child: SmolText(
                            text: 'Total rémuneration imposable (Salaire brut)',
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),

                        // Base non-imposables
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 120,
                          child: SmolText(
                            text: 'Transport',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 120,
                          child: SmolText(
                            text: 'Soins médicaux',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 120,
                          child: SmolText(
                            text: 'Logement',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 130,
                          child: SmolText(
                            text: 'Allocation familiale',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 120,
                          child: SmolText(
                            text: '15aine',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 130,
                          child: SmolText(
                            text: 'Avance sur salaire',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 120,
                          child: SmolText(
                            text: 'Ancienneté',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'Brut imposable',
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),

                        // Tranches extra-légales
                        TabTitleContainer(
                          width: 200,
                          child: SmolText(
                            text: 'Indemnités de logement extra-légales',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 200,
                          child: SmolText(
                            text: 'Allocations familiales extra-légales',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 200,
                          child: SmolText(
                            text: 'Indemnités de transport extra-légale',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          width: 200,
                          child: SmolText(
                            text: 'Totale extra-légales',
                            textAlign: TextAlign.center,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),

                        // Total Imposable
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 260,
                          child: SmolText(
                            text:
                            'Brut imposable et Base INSS-INPP-ONEM(Net imposable)',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.cyan,
                          width: 200,
                          child: SmolText(
                            text: 'base imposable',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),

                        // Taxes, impots & Cotisation Sociales
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'CNSS',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'IPR',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'IERE',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'INPP',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'ONEM',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.amber,
                          width: 160,
                          child: SmolText(
                            text: 'Total taxes à payer',
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),

                        // Net Salary
                        TabTitleContainer(
                          width: 160,
                          child: SmolText(
                            text: 'Salaire Net',
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                        TabTitleContainer(
                          bkgColor: Colors.blueGrey.shade100,
                          width: 160,
                          child: SmolText(
                            text: '',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Column(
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
                                    width: 40,
                                    child: SmolText(
                                      text: (index + 1).toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary
                                          .withOpacity(0.7),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          child: SmolText(
                                            text: pay.name[0].toUpperCase() +
                                                pay.name
                                                    .substring(1)
                                                    .toLowerCase(),
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSecondary
                                                .withOpacity(0.7),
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
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.registrationNumber,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDateTime(pay.date),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: pay.dailyNumber,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 90,
                                    child: SmolText(
                                      text: pay.dailyRate,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Base imposables
                                  SizedBox(
                                    width: 140,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.monthlyBasicSalary),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.bonus.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: SmolText(
                                      text: pay.overtimeHours.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: SmolText(
                                      text: pay.otherBenefits.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.leaveOfAbsence.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 190,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.grossSalary),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Base non imposables
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.monthlyTransport.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.healthcare.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.accommodation,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: SmolText(
                                      text: pay.familyBenefit.toString(),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: pay.advance_15,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130,
                                    child: SmolText(
                                      text: pay.salaryAdvance,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  SizedBox(
                                    width: 120,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.monthlySeniority),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.taxableGross),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Tranches extra-légales
                                  SizedBox(
                                    width: 200,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.extraLegalTranchesAccomodation),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.extraLegalTranchesFamilyBenefits),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.extraLegalTranchesTransport),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.extraLegalTranches),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Total imposables
                                  SizedBox(
                                    width: 260,
                                    child: SmolText(
                                      text: AllFunction().formatDouble(
                                          pay.taxableNet), // net imposable
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 200,
                                    child: SmolText(
                                      text: AllFunction().formatDouble(
                                          pay.taxableBasis), // base imposable
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Taxes et Impots
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.total_CNSS),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: "${(pay.ipr).toString()} (CDF)",
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: pay.iere,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text:
                                      AllFunction().formatDouble(pay.inpp),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text:
                                      AllFunction().formatDouble(pay.onem),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.totalTaxesToPay),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Total
                                  SizedBox(
                                    width: 160,
                                    child: SmolText(
                                      text: AllFunction()
                                          .formatDouble(pay.netSalary),
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.only(right: 20),
                                    width: 160,
                                    alignment: Alignment.center,
                                    child: GestureDetector(
                                      onTap: () {
                                        createPdf(pay, user);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.only(
                                            left: 10,
                                            top: 5,
                                            right: 10,
                                            bottom: 5),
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
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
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
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  });
}