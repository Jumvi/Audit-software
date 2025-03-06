import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ngoka_software/models/class_manager/user_manager.dart';
import 'package:ngoka_software/models/functions.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/lign.dart';

import '../../models/class_manager/pay_manager.dart';
import '../../models/preferences_manager/shared_preferences.dart';
import '../../widgets/creat_pdf.dart';
import '../../widgets/file_pdf.dart';
import '../../widgets/smol_text.dart';
import '../../widgets/variables.dart';
import 'package:intl/intl.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late ScrollController _scrollController;
  TextEditingController searchController = TextEditingController();
  List<Pay> _pays = [];
  List<int> _selectedPayIds = [];
  bool _isSearch = false;
  bool _selectAll = false;
  List<User> _users = [];
  List<User> _usersPdf = [];

  List<String> dates = [];
  String dropdownType = "";

  @override
  void initState() {
    _scrollController = ScrollController();
    _loadPays();
    _loadUsers();
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    dates = extractMonthAndYear(pays);
    setState(() {
      _pays = pays.reversed.toList();
      dates;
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

  void _toggleSelectAll() {
    setState(() {
      _selectAll = !_selectAll;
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

  List<Pay> downloadSelected(List<Pay> pays, List<int> _selectedIds) {
    return _pays.where((pay) => _selectedIds.contains(pay.id)).toList();
  }

  List<Pay> searchPays(List<Pay> pays, String search) {
    List<Pay> paysSearch = [];
    paysSearch = pays.where((pay) => pay.name.contains(search)).toList();
    return paysSearch;
  }

  List<String> extractMonthAndYear(List<Pay> pays) {
    DateFormat inputFormat = DateFormat('d/M/yyyy');
    DateFormat outputFormat = DateFormat('M/yyyy');
    List<String> monthYearList = [];

    for (var pay in pays) {
      DateTime parsedDate =
          inputFormat.parse(AllFunction().formatDateTime(pay.date));
      String monthYear = outputFormat.format(parsedDate);
      if (!monthYearList.contains(monthYear)) {
        monthYearList.add(monthYear);
      }
    }
    return monthYearList;
  }

  List<Pay> filterByDate(List<Pay> pays, String filterDate) {
    DateFormat dateFormat = DateFormat('d/M/yyyy');
    DateTime filterDateTime = dateFormat.parse(filterDate);

    return pays.where((pay) {
      DateTime payDate =
          dateFormat.parse(AllFunction().formatDateTime(pay.date));
      return payDate.month == filterDateTime.month &&
          payDate.year == filterDateTime.year;
    }).toList();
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
                  text: (dropdownType == ""
                          ? _pays.length
                          : filterByDate(_pays, "1/$dropdownType").length)
                      .toString(),
                  size: 16,
                ),
                SmolText(text: " Travailleurs"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DottedBorder(
                  color: Theme.of(context).colorScheme.onSecondary,
                  strokeWidth: 0.5,
                  dashPattern: [5, 3],
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Row(
                      children: [
                        SmolText(text: "Date: "),
                        sizedBox2,
                        SizedBox(
                          width: 120,
                          height: 30,
                          child: DropdownButtonFormField(
                            menuMaxHeight: 200,
                            focusColor: dropdownType != ""
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.background,
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(
                                  left: 15, right: 10, top: 0, bottom: 0),
                              enabledBorder: OutlineInputBorder(
                                gapPadding: 0,
                                borderRadius: borderRadius_3,
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                gapPadding: 0,
                                borderRadius: borderRadius_3,
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                            value: dropdownType.isEmpty ? null : dropdownType,
                            onChanged: (String? newValue) {
                              setState(() {
                                dropdownType = newValue!;
                                filterByDate(_pays, "1/$dropdownType");
                              });
                            },
                            items: dates
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: SmolText(
                                  text: value,
                                  size: 14,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        if (dropdownType != "") sizedBox3,
                        if (dropdownType != "")
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                dropdownType = "0/0/0";
                                filterByDate(_pays, dropdownType);
                                dropdownType = "";
                              });
                            },
                            child: const Icon(CupertinoIcons.xmark_circle_fill),
                          )
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        dropdownType == ""
                            ? filePdf(
                                _selectedPayIds.isEmpty
                                    ? _pays
                                    : downloadSelected(
                                        _pays,
                                        _selectedPayIds,
                                      ),
                                '',
                              )
                            : filePdf(
                                _selectedPayIds.isEmpty
                                    ? filterByDate(_pays, "1/$dropdownType")
                                    : downloadSelected(
                                        filterByDate(_pays, "1/$dropdownType"),
                                        _selectedPayIds),
                                dropdownType,
                              );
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
                )
              ],
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                Container(
                  color: Theme.of(context).colorScheme.inversePrimary,
                  child: GestureDetector(
                    onTap: _toggleSelectAll,
                    child: Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: MediaQuery.of(context).size.width * 0.04,
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: _selectAll
                                ? BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                color:
                                Theme.of(context).colorScheme.primary)
                                : BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(),
                            ),
                            child: _selectAll
                                ? Icon(
                              CupertinoIcons.checkmark_alt,
                              color: Theme.of(context)
                                  .colorScheme
                                  .background,
                              size: 20,
                            )
                                : null,
                          ),
                        ),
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
                ),
                Column(
                  children: List.generate(
                      dropdownType == ""
                          ? _pays.length
                          : filterByDate(_pays, "1/$dropdownType").length,
                          (index) {
                        final pay = dropdownType == ""
                            ? _pays[index]
                            : filterByDate(_pays, "1/$dropdownType")[index];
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
                              GestureDetector(
                                onTap: () {
                                  _togglePaySelection(pay.id);
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      width:
                                      MediaQuery.of(context).size.width * 0.04,
                                      child: Container(
                                        height: 20,
                                        width: 20,
                                        decoration: _selectedPayIds.contains(pay.id)
                                            ? BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(5),
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary)
                                            : BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(5),
                                            border: Border.all()),
                                        child: _selectedPayIds.contains(pay.id)
                                            ? Icon(
                                          CupertinoIcons.checkmark_alt,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .background,
                                          size: 20,
                                        )
                                            : null,
                                      ),
                                    ),
                                    Container(
                                      alignment: Alignment.center,
                                      width:
                                      MediaQuery.of(context).size.width * 0.04,
                                      child: SmolText(
                                        text: (index + 1).toString(),
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width *
                                              0.1,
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
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: pay.registrationNumber,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text:
                                        AllFunction().formatDateTime(pay.date),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: pay.dailyNumber,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: pay.numberOfDaysOfSpecialLeave,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: pay.dailyRate,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.05,
                                      child: SmolText(
                                        text: pay.dailyTransport,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.dailySeniorityRate),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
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
                                      width:
                                      MediaQuery.of(context).size.width * 0.05,
                                      child: SmolText(
                                        text: pay.accommodation,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.monthlyTransport),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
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
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.leaveOfAbsence),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.grossSalary),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.taxableGross),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.CNSS_employee),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.taxableNet),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.04,
                                      child: SmolText(
                                        text: pay.ipr.toString(),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.04,
                                      child: SmolText(
                                        text: pay.advance_15,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: pay.salaryAdvance,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.netSalary),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.04,
                                      child: SmolText(
                                        text: pay.iere.toString(),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.07,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.CNSS_employer),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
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
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: AllFunction().formatDouble(pay.inpp),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.06,
                                      child: SmolText(
                                        text: AllFunction().formatDouble(pay.onem),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width:
                                      MediaQuery.of(context).size.width * 0.1,
                                      child: SmolText(
                                        text: AllFunction()
                                            .formatDouble(pay.totalTaxesToPay),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSecondary,
                                      ),
                                    ),
                                    GestureDetector(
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
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                          ),
                                        ),
                                        child: SmolText(
                                          text: "Exporter PDF",
                                          color:
                                          Theme.of(context).colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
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
  }
// value: _selectedPayIds.contains(pay.id),
// onChanged: (bool? value) {
// if (value != null) {
// _togglePaySelection(pay.id);
// }
// },
// if (printing) {
//   Navigator.pushReplacementNamed(context, "pages/home");
//   await Printing.layoutPdf(
//     onLayout: (PdfPageFormat format) async => pdf.save(),
//   );
// }
}
