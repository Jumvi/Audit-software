import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ngoka_software/models/class_manager/user_manager.dart';
import 'package:ngoka_software/models/functions.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/lign.dart';
import 'package:ngoka_software/widgets/my_button.dart';

import '../../models/class_manager/pay_manager.dart';
import '../../models/preferences_manager/shared_preferences.dart';
import '../../widgets/creat_pdf.dart';
import '../../widgets/smol_text.dart';
import '../../widgets/variables.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  TextEditingController searchController = TextEditingController();
  List<Pay> _pays = [];
  List<int> _selectedPayIds = [];
  bool _isSearch = false;
  bool _selectAll = false;
  List<User> _users = [];
  List<User> _usersPdf = [];

  @override
  void initState() {
    _loadPays();
    _loadUsers();
    // TODO: implement initState
    super.initState();
  }

  Future<void> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    setState(() {
      _pays = pays.reversed.toList();
    });
  }

  Future<void> _loadUsers() async {
    final users = await MyPreferences.getUsers();
    setState(() {
      _users = users.reversed.toList();
    });
  }

  getUser(List<User> users, String name) {
    setState(() {
      _usersPdf = users.where((user) => user.name == name).toList();
    });
  }

  void _togglePaySelection(int payId) {
    setState(() {
      if (_selectedPayIds.contains(payId)) {
        _selectedPayIds.remove(payId);
      } else {
        _selectedPayIds.add(payId);
      }
    });
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      _selectAll =
          value ?? false; // Assurez-vous de gérer le cas où value est null
      if (_selectAll) {
        _selectedPayIds = _pays.map((pay) => pay.id).toList();
      } else {
        _selectedPayIds.clear();
      }
    });
  }

  void _deleteSelectedPays() async {
    setState(() {
      _pays.removeWhere((pay) => _selectedPayIds.contains(pay.id));
      _selectedPayIds.clear();
      _savePaysToPrefs(_pays);
      _selectAll =
          false; // Réinitialiser la sélection globale après suppression
    });
  }

  Future<void> _savePaysToPrefs(List<Pay> pays) async {
    await MyPreferences.clearPays(); // Efface tous les utilisateurs actuels
    for (var pay in pays) {
      await MyPreferences.addPayPerson(
          pay); // Ajoute chaque utilisateur à nouveau
    }
  }

  List<Pay> searchPays(List<Pay> pays, String search) {
    List<Pay> paysSearch = [];
    paysSearch = pays.where((pay) => pay.name.contains(search)).toList();
    return paysSearch;
  }

  List<Pay> filterPayUser(List<Pay> pays, String name) {
    List<Pay> paysSearch = [];
    paysSearch = pays.where((pay) => pay.name.contains(name)).toList();
    return paysSearch;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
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
                child: SmolText(text: "Retour", size: 14),
              ),
            ),
            const Expanded(child: SizedBox()),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              child: CupertinoSearchTextField(
                padding:
                    const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10),
                placeholder: "Recherche sur travailleur...",
                placeholderStyle: const TextStyle(
                  fontFamily: 'Figtree',
                  letterSpacing: 0,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.normal,
                ),
                style: const TextStyle(
                  fontFamily: 'Figtree',
                  letterSpacing: 0,
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.normal,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 0.5,
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                  borderRadius: borderRadius_3,
                ),
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    if (value != '') {
                      _isSearch = true;
                      _pays = searchPays(_pays, value);
                    } else {
                      _isSearch = false;
                      _loadPays();
                    }
                  });
                },
                onTap: () {},
                onSuffixTap: () {
                  searchController.clear();
                  AllFunction().closeKeyboard(context);
                  setState(() => _isSearch = false);
                  _loadPays();
                },
                onSubmitted: (value) {},
              ),
            ),
            const Expanded(child: SizedBox())
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Row(
              children: [
                BoldText(
                  text: _pays.length.toString(),
                  size: 16,
                ),
                SmolText(text: " Travailleurs"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Row(
              children: [
                const Expanded(child: SizedBox()),
                GestureDetector(
                  onTap: _deleteSelectedPays,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    child: SizedBox(
                      height: 30,
                      child: Row(children: [
                        const Icon(
                          CupertinoIcons.delete,
                          color: Colors.red,
                        ),
                        sizedBox2,
                        SmolText(
                          text: "Supprimer",
                          color: Colors.red,
                        ),
                      ]),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Container(
            color: Theme.of(context).colorScheme.inversePrimary,
            child: CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              title: Row(
                children: [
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
              value: _selectAll,
              onChanged: _toggleSelectAll,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _pays.length,
              itemBuilder: (context, index) {
                final pay = _pays[index];
                String date = AllFunction().formatDateTime(pay.date);
                return Column(
                  children: [
                    CheckboxListTile(
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                width:
                                    MediaQuery.of(context).size.width * 0.17,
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
                        ],
                      ),
                      secondary: GestureDetector(
                        onTap: () {
                          getUser(_users, pay.name);
                          createPdf(pay, _usersPdf[0]);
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
                          child: SmolText(
                            text: "Exporter PDF",
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                      value: _selectedPayIds.contains(pay.id),
                      onChanged: (bool? value) {
                        if (value != null) {
                          _togglePaySelection(pay.id);
                        }
                      },
                    ),
                    const Lign(indent: 0, endIndent: 0)
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

// if (printing) {
//   Navigator.pushReplacementNamed(context, "pages/home");
//   await Printing.layoutPdf(
//     onLayout: (PdfPageFormat format) async => pdf.save(),
//   );
// }
}
