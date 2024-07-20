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
                child: BoldText(text: "Bulletin de paie"),
              ),

              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      filePdf(pays, user);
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
                  width: MediaQuery.of(context).size.width * 0.17,
                  child: SmolText(
                    text: 'Nom',
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.17,
                  child: SmolText(
                    text: 'Taux horaire',
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.17,
                  child: SmolText(
                    text: 'Heure de service',
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.134,
                  child: SmolText(
                    text: 'Salaire',
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.1,
                  child: SmolText(
                    text: 'Date',
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: pays.length,
              itemBuilder: (context, index) {
                final pay = pays[index];
                bool isEven = index % 2 == 0;
                String date = AllFunction().formatDateTime(pay.date);
                return Container(
                  color: !isEven
                      ? Theme.of(context)
                          .colorScheme
                          .inversePrimary
                          .withOpacity(0.2)
                      : null,
                  child: Column(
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
                                width: MediaQuery.of(context).size.width * 0.17,
                                child: SmolText(
                                  text: pay.name[0].toUpperCase() +
                                      pay.name.substring(1).toLowerCase(),
                                ),
                              ),
                              SmolText(
                                text: pay.lastname,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSecondary
                                    .withOpacity(0.7),
                              )
                            ],
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.17,
                            child: SmolText(
                              text: "${pay.hourlyRate} \$/h",
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.17,
                            child: SmolText(
                              text: "${pay.hours} h",
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.134,
                            child: SmolText(
                              text: "${pay.salary.toString()} \$",
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            child: SmolText(
                              text: date,
                            ),
                          ),
                          const Expanded(child: SizedBox()),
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
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                child: SmolText(
                                  text: "Exporter PDF",
                                  color: Theme.of(context).colorScheme.primary,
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
              },
            ),
          ),
        ],
      ),
    );
  });
}
