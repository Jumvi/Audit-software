import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/models/preferences_manager/shared_preferences.dart';
import 'package:ngoka_software/widgets/field_widget.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';

import '../../generated/assets.dart';
import '../../models/class_manager/user_manager.dart';
import '../../models/functions.dart';
import '../../widgets/bold_text.dart';
import '../../widgets/lign.dart';
import '../../widgets/my_text_field.dart';
import '../../widgets/variables.dart';

class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  TextEditingController name = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController number = TextEditingController();
  TextEditingController department = TextEditingController();
  TextEditingController post = TextEditingController();
  TextEditingController registrationNumber = TextEditingController();
  TextEditingController dailyRate = TextEditingController();
  TextEditingController dailyTransport = TextEditingController();
  TextEditingController accommodation = TextEditingController();

  double sumSalary = 0.0;
  bool _isChecked = false;
  bool _isChecked2 = false;
  String imagePath = '';
  Uint8List? image;
  String nationality = '';
  List<User> _users = [];
  bool _isSave = false;
  List<String> statusStateList = [
    "National",
    "Assimilé",
  ];
  String stateStatus = "";

  @override
  void initState() {
    _loadUsers();
    stateStatus = statusStateList[0];
    super.initState();
  }

  Future<void> _loadUsers() async {
    final users = await MyPreferences.getUsers();
    setState(() {
      _users = users;
    });
  }

  Future<void> _addUser() async {
    if (name.text.isNotEmpty &&
        lastName.text.isNotEmpty &&
        department.text.isNotEmpty &&
        post.text.isNotEmpty &&
        sumSalary != 0.0) {
      if (image != null) {
        imagePath = AllFunction().uint8ListToString(image!);
      }
      final newUser = User(
        id: _users.length,
        name: name.text.trim().toLowerCase(),
        lastName: lastName.text.trim().toLowerCase(),
        number: number.text.trim().toLowerCase(),
        imagePath: imagePath,
        stateStatus: stateStatus,
        department: department.text.trim().toLowerCase(),
        post: post.text.trim().toLowerCase(),
        registrationNumber: registrationNumber.text.trim().toLowerCase(),
        dailyRate: dailyRate.text.trim().toLowerCase(),
        dailyTransport: dailyTransport.text.trim().toLowerCase(),
        accommodation: accommodation.text.trim().toLowerCase(),
        // nationality: nationality,
        isSign: _isChecked,
      );
      await MyPreferences.addUser(newUser);
      _loadUsers();
      setState(() => _isSave = true);
      final snackBar = SnackBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        content: SmolText(text: 'Enregistrement réussi'),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      final snackBar = SnackBar(
        backgroundColor: Theme.of(context).colorScheme.onSecondary,
        content:
            SmolText(text: 'Veuillez compléter toutes les informations !!!'),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: false,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding:
                const EdgeInsets.only(left: 10, top: 5, right: 10, bottom: 5),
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
      ),
      body: Center(
        child: Container(
          width: 700,
          padding:
              const EdgeInsets.only(left: 30, right: 30, top: 50, bottom: 10),
          decoration: BoxDecoration(
              color: Theme.of(context).canvasColor,
              borderRadius: borderRadius_2,
              border: Border.all(
                width: 0.5,
                color: Theme.of(context).colorScheme.primary,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: -5,
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                )
              ]),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      BoldText(text: "Fiche d'enregistrement"),
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor:
                                Theme.of(context).colorScheme.inversePrimary,
                            backgroundImage:
                                image != null ? MemoryImage(image!) : null,
                            child: IconButton(
                              onPressed: () async {
                                image = await AllFunction().getImage();
                                setState(() => image);
                                if (!mounted) return;
                              },
                              icon: Icon(image == null
                                  ? CupertinoIcons.photo
                                  : CupertinoIcons.pen),
                            ),
                          ),
                          sizedBox,
                          SmolText(text: "Ajouter le profil"),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
                  sizedBox,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(CupertinoIcons.person_alt, size: 30),
                      const SizedBox(width: 100),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            fieldWidget(
                              context: context,
                              controller: name,
                              title: 'Nom',
                              placeholder: 'entrez le nom...',
                            ),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: lastName,
                              title: 'Post-Nom',
                              placeholder: 'entrez le post-nom...',
                            ),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: number,
                              title: 'Numéro',
                              placeholder: 'entrez le numéro...',
                            ),
                            sizedBox,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SmolText(text: 'Status État'),
                                sizedBox3,
                                PopupMenuButton<int>(
                                  shape: RoundedRectangleBorder(
                                      borderRadius: borderRadius_3),
                                  color:
                                      Theme.of(context).colorScheme.background,
                                  padding: const EdgeInsets.all(0),
                                  elevation: 10,
                                  itemBuilder: (context) => List.generate(
                                    statusStateList.length,
                                    (index) => PopupMenuItem<int>(
                                      value: index,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.only(
                                              top: 5,
                                              bottom: 5,
                                              left: 10,
                                              right: 10,
                                            ),
                                            margin: const EdgeInsets.only(
                                                top: 5, bottom: 5),
                                            child: SmolText(
                                                text: statusStateList[index]),
                                          ),
                                          const Lign(indent: 0, endIndent: 0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  onSelected: (value) async {
                                    setState(() {
                                      stateStatus = statusStateList[value];
                                    });
                                  },
                                  child: Container(
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: borderRadius_3,
                                        border: Border.all(
                                          width: 0.5,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSecondary,
                                        ),
                                      ),
                                      child: SmolText(text: stateStatus)),
                                ),
                              ],
                            ),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     SmolText(text: "Nationalité locale"),
                            //     Checkbox(
                            //       value: _isChecked2,
                            //       onChanged: (bool? value) {
                            //         setState(() {
                            //           _isChecked2 = value ?? false;
                            //           if (_isChecked2) {
                            //             nationality = 'N';
                            //           } else {
                            //             nationality = 'E';
                            //           }
                            //         });
                            //       },
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.work, size: 30),
                      const SizedBox(width: 100),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            fieldWidget(
                              context: context,
                              controller: department,
                              title: 'Département',
                              placeholder: 'entrez le département...',
                            ),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: post,
                              title: 'Poste',
                              placeholder: 'entrez le poste...',
                            ),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: registrationNumber,
                              title: 'Matricule',
                              placeholder: 'entrez le matricule...',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(CupertinoIcons.money_dollar_circle_fill,
                          size: 30),
                      const SizedBox(width: 100),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            fieldWidget(
                                context: context,
                                controller: dailyRate,
                                title: 'Taux journalier',
                                placeholder: 'entrez le taux journalier...',
                                onChanged: (value) {
                                  setState(() {
                                    sumSalary = double.parse(dailyRate.text);
                                  });
                                }),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: dailyTransport,
                              title: 'Transport journalier',
                              placeholder: 'entrez le transport journalier...',
                            ),
                            sizedBox,
                            fieldWidget(
                              context: context,
                              controller: accommodation,
                              title: 'Logement',
                              placeholder: 'coût du logement...',
                            ),
                            const SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                BoldText(text: "Taux journalier:"),
                                sizedBox2,
                                BoldText(text: "$sumSalary \$/j"),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
                  Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                    SmolText(
                      text: "Status",
                    ),
                  ]),
                  sizedBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 80,
                        child: Image.asset(_isChecked
                            ? Assets.assetsSignTrue
                            : Assets.assetsSignFalse),
                      ),
                      Checkbox(
                        value: _isChecked,
                        onChanged: (bool? value) {
                          setState(() {
                            _isChecked = value ?? false;
                          });
                        },
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: MyButton(onTap: _addUser, children: [
        SmolText(
          text: _isSave ? "Valider" : "Enregistrer",
          color: Theme.of(context).colorScheme.background,
        ),
        sizedBox2,
        Icon(
          _isSave
              ? CupertinoIcons.checkmark
              : CupertinoIcons.square_arrow_down_fill,
          color: Theme.of(context).colorScheme.background,
        )
      ]),
    );
  }
}
