import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/models/class_manager/pay_manager.dart';
import 'package:ngoka_software/models/preferences_manager/ProviderManager.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/lign.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:ngoka_software/widgets/variables.dart';
import 'package:provider/provider.dart';

import '../models/class_manager/user_manager.dart';
import '../models/functions.dart';
import '../models/preferences_manager/shared_preferences.dart';

showDialogPay(BuildContext context, User user) {
  TextEditingController numberOfDaysOfSpecialLeave =
      TextEditingController(text: '0');
  TextEditingController dailyNumber = TextEditingController(text: '0');
  TextEditingController salaryAdvance = TextEditingController(text: '0');
  // TextEditingController ipr = TextEditingController(text: '0');
  // TextEditingController iere = TextEditingController(text: '0');
  TextEditingController advance_15 = TextEditingController(text: '0');
  String salaryMonthly = '';

  double sumSalary = 0.0;
  List<Pay> _pays = [];

  Future<List<Pay>> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    return pays;
  }

  List<String> initMenu = [
    "CDF",
    "\$",
  ];
  String devise = initMenu[0];

  DateTime? _selectedDate;

  Future<void> _addPay() async {
    _pays = await _loadPays();

    double dailySeniorityRate = 0.0;
    double monthlyBasicSalary = 0.0;
    double monthlyTransport = 0.0;
    double monthlySeniority = 0.0;
    double leaveOfAbsence = 0.0;
    double grossSalary = 0.0;
    double taxableGross = 0.0;
    double CNSS_employee = 0.0;
    double taxableNet = 0.0;
    double ipr = 0.0;
    double netSalary = 0.0;
    double CNSS_employer = 0.0;
    double total_CNSS = 0.0;
    double inpp = 0.0;
    double onem = 0.0;
    double totalTaxesToPay = 0.0;

    if (dailyNumber.text.isNotEmpty) {
      dailySeniorityRate = double.parse(user.dailyRate) * 0.03;

      monthlyBasicSalary =
          double.parse(user.dailyRate) * double.parse(dailyNumber.text);

      monthlyTransport =
          double.parse(user.dailyTransport) * double.parse(dailyNumber.text);

      monthlySeniority = dailySeniorityRate * double.parse(dailyNumber.text);

      leaveOfAbsence = double.parse(user.dailyRate) *
          double.parse(numberOfDaysOfSpecialLeave.text);

      grossSalary = monthlyBasicSalary +
          double.parse(user.accommodation) +
          monthlyTransport +
          monthlySeniority +
          leaveOfAbsence;

      taxableGross = grossSalary + monthlySeniority + leaveOfAbsence;

      CNSS_employee = taxableGross * 0.05;

      taxableNet = taxableGross - CNSS_employee;

      if (user.nationality == 'N') {
        if (taxableNet <= 0) {
          ipr = 2000;
        } else if (taxableNet <= 162000) {
          ipr = taxableNet * 0.03;
        } else if (taxableNet <= 1800000) {
          ipr = 4860 + (taxableNet - 162000) * 0.15;
        } else if (taxableNet <= 3600000) {
          ipr = 250560 + (taxableNet - 1800000) * 0.30;
        } else if (taxableNet <= 14399999) {
          ipr = 790560 + (taxableNet - 3600000) * 0.40;
        }
      } else {
        ipr = taxableNet * 0.30;
      }

      netSalary = grossSalary -
          CNSS_employee -
          ipr -
          // double.parse(ipr.text) -
          double.parse(advance_15.text) -
          double.parse(salaryAdvance.text);

      CNSS_employer = taxableGross * 0.13;

      total_CNSS = CNSS_employee + CNSS_employer;

      inpp = taxableGross * 0.03;

      onem = taxableGross * 0.002;

      totalTaxesToPay = total_CNSS +
          ipr +
          // double.parse(ipr.text) +
          // double.parse(iere.text) +
          inpp +
          onem;

      final newPay = Pay(
        id: _pays.length,
        name: user.name,
        lastName: user.lastName,
        number: user.number,
        imagePath: user.imagePath,
        department: user.department,
        post: user.post,
        registrationNumber: user.registrationNumber,
        numberOfDaysOfSpecialLeave: numberOfDaysOfSpecialLeave.text,
        dailyRate: user.dailyRate,
        dailyTransport: user.dailyTransport,
        accommodation: user.accommodation,
        dailyNumber: dailyNumber.text,
        salaryAdvance: salaryAdvance.text,
        ipr: ipr.toStringAsFixed(2),
        iere: '0',
        // ipr: ipr.text,
        // iere: iere.text,
        advance_15: advance_15.text,
        salaryMonthly: salaryMonthly,
        dailySeniorityRate: dailySeniorityRate,
        monthlyBasicSalary: monthlyBasicSalary,
        monthlyTransport: monthlyTransport,
        monthlySeniority: monthlySeniority,
        leaveOfAbsence: leaveOfAbsence,
        grossSalary: grossSalary,
        taxableGross: taxableGross,
        CNSS_employee: CNSS_employee,
        taxableNet: taxableNet,
        netSalary: netSalary,
        CNSS_employer: CNSS_employer,
        total_CNSS: total_CNSS,
        inpp: inpp,
        onem: onem,
        totalTaxesToPay: totalTaxesToPay,
        date: _selectedDate!,
        devise: devise,
      );
      await MyPreferences.addPayPerson(newPay);
      _loadPays();
      final snackBar = SnackBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        content: SmolText(text: 'Payement réussi'),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // Navigator.of(context).pop();
    } else {
      final snackBar = SnackBar(
        backgroundColor: Theme.of(context).colorScheme.onSecondary,
        content:
            SmolText(text: 'Veuillez compléter toutes les informations !!!'),
      );
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  //show a dialog box to ask user to confirm to remove from cart
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      surfaceTintColor: Theme.of(context).colorScheme.inversePrimary,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius_2,
      ),
      content: StatefulBuilder(
          // You need this, notice the parameters below:
          builder: (BuildContext context, StateSetter setState) {
        Future<void> _selectDate(BuildContext context) async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2101),
          );
          if (picked != null && picked != _selectedDate)
            setState(() {
              _selectedDate = picked;
            });
        }

        return Consumer<ProviderManager>(
            builder: (context, providerManager, child) {
          return IntrinsicHeight(
            child: Column(
              children: [
                SmolText(text: "Payement"),
                sizedBox,
                sizedBox,
                sizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmolText(text: 'Date'),
                    sizedBox3,
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: borderRadius_3,
                          border: Border.all(
                            width: 0.5,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                        ),
                        child: SmolText(
                          text: _selectedDate == null
                              ? 'Sélectionner une date'
                              : AllFunction().formatDateTime(_selectedDate!),
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmolText(text: 'Devise'),
                    sizedBox3,
                    PopupMenuButton<int>(
                      shape:
                          RoundedRectangleBorder(borderRadius: borderRadius_3),
                      color: Theme.of(context).colorScheme.background,
                      padding: const EdgeInsets.all(0),
                      elevation: 10,
                      itemBuilder: (context) => List.generate(
                        initMenu.length,
                        (index) => PopupMenuItem<int>(
                          value: index,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.only(
                                  top: 5,
                                  bottom: 5,
                                  left: 10,
                                  right: 10,
                                ),
                                margin:
                                    const EdgeInsets.only(top: 5, bottom: 5),
                                child: SmolText(text: initMenu[index]),
                              ),
                              const Lign(indent: 0, endIndent: 0),
                            ],
                          ),
                        ),
                      ),
                      onSelected: (value) async {
                        setState(() {
                          devise = initMenu[value];
                        });
                      },
                      child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: borderRadius_3,
                            border: Border.all(
                              width: 0.5,
                              color: Theme.of(context).colorScheme.onSecondary,
                            ),
                          ),
                          child: SmolText(text: devise)),
                    ),
                  ],
                ),
                sizedBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmolText(text: 'Taux Journalier:'),
                    sizedBox3,
                    SmolText(
                      text: "${user.dailyRate} \$/h",
                    ),
                  ],
                ),
                sizedBox,
                payTextInputFrom(context, dailyNumber, "Nbre de jrs (j):"),
                sizedBox,
                payTextInputFrom(context, numberOfDaysOfSpecialLeave,
                    "Nbre de jrs congé de circonstance:"),
                sizedBox,
                payTextInputFrom(context, salaryAdvance, "Avance sur salaire:"),
                sizedBox,
                payTextInputFrom(context, advance_15, "15aine:"),
                // sizedBox,
                // payTextInputFrom(context, iere,
                //     "IERE(Indemnité de Résidence et d’Éloignement):"),
                // sizedBox,
                // payTextInputFrom(
                //     context, ipr, "IPR(Impôt Professionnel sur les Revenus):"),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MaterialButton(
                      onPressed: () {
                        dailyNumber.clear();
                        salaryAdvance.clear();
                        // ipr.clear();
                        // iere.clear();
                        advance_15.clear();

                        Navigator.of(context).pop();
                      },
                      child: SmolText(text: "Annuler"),
                    ),
                    sizedBox2,
                    !providerManager.isLoading
                        ? MaterialButton(
                            onPressed: () {
                              setState(() {
                                providerManager.isLoading = true;
                                print(providerManager.isLoading);
                                Timer(const Duration(seconds: 3), () {
                                  _addPay();
                                  providerManager.isLoading = false;
                                  providerManager.isFinish = true;
                                });
                              });
                            },
                            child: SmolText(
                              text: "Générer",
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          )
                        : CupertinoActivityIndicator(
                            color: Theme.of(context).colorScheme.primary),
                  ],
                )
              ],
            ),
          );
        });
      }),
    ),
  );
}

Widget payTextInputFrom(
    BuildContext context, TextEditingController controller, String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SmolText(text: title),
      sizedBox2,
      SizedBox(
        width: 80,
        child: CupertinoTextField(
          controller: controller,
          textAlign: TextAlign.center,
          decoration: BoxDecoration(
            borderRadius: borderRadius_3,
            border: Border.all(
              width: 0.5,
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
          // placeholder: ,
          style: const TextStyle(
            fontFamily: 'Figtree',
            letterSpacing: 0,
            decoration: TextDecoration.none,
            fontWeight: FontWeight.normal,
          ),
          placeholderStyle: TextStyle(
            color: Theme.of(context).colorScheme.onSecondary,
            fontFamily: 'Figtree',
            letterSpacing: 0,
            decoration: TextDecoration.none,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    ],
  );
}
