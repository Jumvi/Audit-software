import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:provider/provider.dart';

import '../../generated/assets.dart';
import '../../models/class_manager/pay_manager.dart';
import '../../models/class_manager/user_manager.dart';
import '../../models/functions.dart';
import '../../models/preferences_manager/ProviderManager.dart';
import '../../models/preferences_manager/shared_preferences.dart';
import '../../widgets/bold_text.dart';
import '../../widgets/pay.dart';
import '../../widgets/pay_history.dart';
import '../../widgets/variables.dart';

class DetailUserPage extends StatefulWidget {
  const DetailUserPage({super.key, required this.user});

  final User user;

  @override
  State<DetailUserPage> createState() => _DetailUserPageState();
}

class _DetailUserPageState extends State<DetailUserPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  String name = '';
  String lastName = '';
  String number = '';
  // String nationality = '';

  String department = '';
  String post = '';
  String registrationNumber = '';

  String dailyRate = '';
  String dailyTransport = '';
  String accommodation = '';
  bool _isChecked = false;

  String imagePath = '';
  Uint8List? image;
  List<Pay> _pays = [];

  // List<User> _users = [];
  // List<User> _usersPdf = [];

  @override
  void initState() {
    name = widget.user.name;
    lastName = widget.user.lastName;
    number = widget.user.number;
    imagePath = widget.user.imagePath;
    // nationality = widget.user.nationality;
    // print(nationality);
    department = widget.user.department;
    post = widget.user.post;
    registrationNumber = widget.user.registrationNumber;
    dailyRate = widget.user.dailyRate;
    dailyTransport = widget.user.dailyTransport;
    accommodation = widget.user.accommodation;
    _isChecked = widget.user.isSign;
    image = AllFunction().stringToUint8List(imagePath);
    _loadPays();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: const Offset(0.0, 0.5),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
    _loadPays();
    super.initState();
  }

  Future<void> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    final filterPay = filterPayUser(pays, name);
    setState(() {
      _pays = filterPay.reversed.toList();
    });
  }

  List<Pay> filterPayUser(List<Pay> pays, String name) {
    List<Pay> paysSearch = [];
    paysSearch = pays.where((pay) => pay.name.contains(name)).toList();
    return paysSearch;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleContainer() {
    if (_controller.status != AnimationStatus.completed) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderManager>(
        builder: (context, providerManager, child) {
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
              GestureDetector(
                onTap: () {
                  _loadPays();
                  _toggleContainer();
                  providerManager.isShow = true;
                },
                child: Container(
                  padding: const EdgeInsets.only(
                      left: 10, top: 5, right: 10, bottom: 5),
                  decoration: BoxDecoration(
                    borderRadius: borderRadius_3,
                    color: Theme.of(context).colorScheme.primary,
                    border: Border.all(
                      width: 0.5,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  child: Row(
                    children: [
                      SmolText(
                        text: "Historique de Paie",
                        color: Theme.of(context).colorScheme.background,
                        size: 14,
                      ),
                      sizedBox2,
                      Icon(
                        CupertinoIcons.doc_plaintext,
                        color: Theme.of(context).colorScheme.background,
                        size: 20,
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  _controller.reverse();
                  providerManager.isShow = false;
                },
                child: Opacity(
                  opacity: providerManager.isShow ? 0.5 : 1,
                  child: Container(
                    width: 700,
                    padding: const EdgeInsets.only(
                        left: 30, right: 30, top: 50, bottom: 10),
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
                                      backgroundColor: Theme.of(context)
                                          .colorScheme
                                          .inversePrimary,
                                      backgroundImage: image != null
                                          ? MemoryImage(
                                            image!,
                                            )
                                          : null,
                                      child: image == null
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                                lastName
                                                    .substring(1)
                                                    .toLowerCase(),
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
                                                number
                                                    .substring(1)
                                                    .toLowerCase(),
                                          ),
                                        ],
                                      ),
                                      sizedBox,
                                      // nationality == 'N'?  SmolText(text: 'Nationalité locale'):SmolText(text: 'Nationalité étrangere'),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SmolText(text: 'Département:'),
                                          sizedBox3,
                                          SmolText(
                                            text: department[0].toUpperCase() +
                                                department
                                                    .substring(1)
                                                    .toLowerCase(),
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
                                      sizedBox,
                                      Row(
                                        children: [
                                          SmolText(text: 'Matricule:'),
                                          sizedBox3,
                                          SmolText(
                                            text: registrationNumber,
                                          ),
                                        ],
                                      ),
                                      sizedBox,
                                      sizedBox,
                                      Row(
                                        children: [
                                          SmolText(
                                              text: 'Transport journalier:'),
                                          sizedBox3,
                                          SmolText(
                                            text: dailyTransport,
                                          ),
                                        ],
                                      ),
                                      sizedBox,
                                      Row(
                                        children: [
                                          SmolText(text: 'Logement:'),
                                          sizedBox3,
                                          SmolText(
                                            text: accommodation,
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
                                const Icon(
                                    CupertinoIcons.money_dollar_circle_fill,
                                    size: 30),
                                const SizedBox(width: 100),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      BoldText(text: "Taux Journalier:"),
                                      sizedBox2,
                                      BoldText(text: "$dailyRate \$/j"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 50),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: 80,
                                    child: SmolText(
                                      text: "Status",
                                    ),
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
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SlideTransition(
                position: _offsetAnimation,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: historyPage(
                    context,
                    _pays,
                    widget.user,
                    _controller,
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: widget.user.isSign
            ? providerManager.isShow != true
                ? MyButton(
                    onTap: () => showDialogPay(context, widget.user),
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
                      ])
                : null
            : null,
      );
    });
  }
}
