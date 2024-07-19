import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/models/class_manager/pay_manager.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:ngoka_software/widgets/variables.dart';

import '../models/class_manager/user_manager.dart';
import '../models/functions.dart';
import '../models/preferences_manager/shared_preferences.dart';

showDialogPay(BuildContext context, User user) {
  TextEditingController numberHour = TextEditingController();
  double sumSalary = 0.0;
  List<Pay> _pays = [];

  Future<List<Pay>> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    return pays;
  }

  Future<void> _addPay(String hours, double salary) async {
    _pays = await _loadPays();
    if (sumSalary != 0.0 && numberHour.text.isNotEmpty) {
      DateTime now = DateTime.now();
      final newPay = Pay(
        id: _pays.length,
        name: user.name,
        lastname:user.lastName,
        hourlyRate: user.salary,
        hours: hours,
        salary: salary,
        date: now,
      );
      await MyPreferences.addPayPerson(newPay);
      _loadPays();
      final snackBar = SnackBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        content: SmolText(text: 'Enregistrement réussi'),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      Navigator.of(context).pop();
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
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.background,
      surfaceTintColor: Theme.of(context).colorScheme.background,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius_2,
      ),
      content: StatefulBuilder(
          // You need this, notice the parameters below:
          builder: (BuildContext context, StateSetter setState) {
        return IntrinsicHeight(
          child: Column(
            children: [
              SmolText(text: "Payement"),
              sizedBox,
              sizedBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmolText(text: "Temps de travail (h):"),
                  SizedBox(
                    width: 80,
                    child: CupertinoTextField(
                      controller: numberHour,
                      textAlign: TextAlign.center,
                      decoration: BoxDecoration(
                        borderRadius: borderRadius_3,
                        border: Border.all(
                          width: 0.5,
                          color: Theme.of(context).colorScheme.inversePrimary,
                        ),
                      ),
                      placeholder: "entrez les heures de travail...",
                      style: const TextStyle(
                        fontFamily: 'Figtree',
                        letterSpacing: 0,
                        decoration: TextDecoration.none,
                        fontWeight: FontWeight.normal,
                      ),
                      placeholderStyle: TextStyle(
                        color: Theme.of(context).colorScheme.inversePrimary,
                        fontFamily: 'Figtree',
                        letterSpacing: 0,
                        decoration: TextDecoration.none,
                        fontWeight: FontWeight.normal,
                      ),
                      onChanged: (value) {
                        if (value != '') {
                          setState(() {
                            sumSalary =
                                double.parse(user.salary) * double.parse(value);
                          });
                        } else {
                          sumSalary = 0.0;
                        }
                      },
                      onEditingComplete: () {
                        if (numberHour.text != '') {
                          setState(() {
                            sumSalary = double.parse(user.salary) *
                                double.parse(numberHour.text);
                          });
                        } else {
                          sumSalary = 0.0;
                        }
                        AllFunction().closeKeyboard(context);
                        Navigator.of(context).pop(true);
                      },
                    ),
                  ),
                ],
              ),
              sizedBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmolText(text: 'Taux horaire:'),
                  sizedBox3,
                  SmolText(
                    text:
                        "${user.salary[0].toUpperCase() + user.salary.substring(1).toLowerCase()} \$/h",
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    CupertinoIcons.money_dollar_circle_fill,
                    size: 30,
                  ),
                  const SizedBox(width: 100),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      BoldText(text: "Salaire :"),
                      sizedBox2,
                      BoldText(text: "$sumSalary \$"),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      }),
      actions: [
        //cancel button
        MaterialButton(
          onPressed: () {
            numberHour.clear();
            Navigator.of(context).pop();
          },
          child: SmolText(text: "Annuler"),
        ),
        sizedBox2,
        MaterialButton(
          onPressed: () => _addPay(numberHour.text, sumSalary),
          child: SmolText(
            text: "Payer",
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    ),
  );
}
