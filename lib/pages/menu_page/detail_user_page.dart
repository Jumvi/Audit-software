import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ngoka_software/models/preferences_manager/shared_preferences.dart';
import 'package:ngoka_software/pages/menu_page/users_page.dart';
import 'package:ngoka_software/widgets/field_widget.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';

import '../../generated/assets.dart';
import '../../models/class_manager/user_manager.dart';
import '../../models/functions.dart';
import '../../widgets/bold_text.dart';
import '../../widgets/my_text_field.dart';
import '../../widgets/pay.dart';
import '../../widgets/variables.dart';

class DetailUserPage extends StatefulWidget {
  const DetailUserPage({super.key, required this.user});

  final User user;

  @override
  State<DetailUserPage> createState() => _DetailUserPageState();
}

class _DetailUserPageState extends State<DetailUserPage> {
  String name = '';
  String lastName = '';
  String number = '';
  String department = '';
  String post = '';
  String salary = '';
  bool _isChecked = false;
  String imagePath = '';

  @override
  void initState() {
    name = widget.user.name;
    lastName = widget.user.lastName;
    number = widget.user.number;
    imagePath = widget.user.imagePath;
    department = widget.user.department;
    post = widget.user.post;
    salary = widget.user.salary;
    _isChecked = widget.user.isSign;
    super.initState();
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
                      BoldText(text: "Fiche du travailleur"),
                      Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor:
                                Theme.of(context).colorScheme.inversePrimary,
                            backgroundImage: imagePath != ''
                                ? FileImage(
                                    File(imagePath),
                                  )
                                : null,
                            child: imagePath == ''
                                ? const Icon(CupertinoIcons.photo)
                                : null,
                          ),
                          sizedBox,
                          SmolText(text: "Profil"),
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
                            Row(
                              children: [
                                SmolText(text: 'Nom:'),
                                sizedBox3,
                                SmolText(
                                  text: name[0].toUpperCase() +
                                      name.substring(1).toLowerCase(),
                                ),
                              ],
                            ),
                            sizedBox,
                            Row(
                              children: [
                                SmolText(text: 'Post-Nom:'),
                                sizedBox3,
                                SmolText(
                                  text: lastName[0].toUpperCase() +
                                      lastName.substring(1).toLowerCase(),
                                ),
                              ],
                            ),
                            sizedBox,
                            Row(
                              children: [
                                SmolText(text: 'Numéro:'),
                                sizedBox3,
                                SmolText(
                                  text: number[0].toUpperCase() +
                                      number.substring(1).toLowerCase(),
                                ),
                              ],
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
                      const Icon(Icons.work, size: 30),
                      const SizedBox(width: 100),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SmolText(text: 'Département:'),
                                sizedBox3,
                                SmolText(
                                  text: department[0].toUpperCase() +
                                      department.substring(1).toLowerCase(),
                                ),
                              ],
                            ),
                            sizedBox,
                            Row(
                              children: [
                                SmolText(text: 'Post:'),
                                sizedBox3,
                                SmolText(
                                  text: post[0].toUpperCase() +
                                      post.substring(1).toLowerCase(),
                                ),
                              ],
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            BoldText(text: "Taux horaire:"),
                            sizedBox2,
                            BoldText(text: "$salary \$/h"),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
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
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: MyButton(
          onTap: () =>
            showDialogPay(context,widget.user)
          ,
          children: [
            SmolText(
              text: "Payer",
              color: Theme.of(context).colorScheme.background,
            ),
            sizedBox2,
            Icon(
              CupertinoIcons.creditcard_fill,
              color: Theme.of(context).colorScheme.background,
            )
          ]),
    );
  }
}
