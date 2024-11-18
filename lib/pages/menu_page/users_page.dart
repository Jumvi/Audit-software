import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/models/functions.dart';
import 'package:ngoka_software/pages/home_page.dart';
import 'package:ngoka_software/pages/other_menu/edit_user_page.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/lign.dart';
import 'package:ngoka_software/widgets/my_button.dart';

import '../../models/class_manager/user_manager.dart';
import '../../models/preferences_manager/shared_preferences.dart';
import '../../widgets/pay.dart';
import '../../widgets/smol_text.dart';
import '../../widgets/variables.dart';
import '../other_menu/detail_user_page.dart';

class UsersPage extends StatefulWidget {
   UsersPage({super.key, this.isReturn = false});
  bool isReturn ;

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  TextEditingController searchController = TextEditingController();
  List<User> _users = [];
  List<int> _selectedUserIds = [];
  bool _isSearch = false;
  bool _selectAll = false;
  String dropdownType = "";
  List<String> status = [
    "Active",
    "En cours",
  ];
  List<String> initMenu = [
    "Details",
    "Payer",
    "Supprimer",
  ];

  @override
  void initState() {
    _loadUsers();
    // TODO: implement initState
    super.initState();
  }

  Future<void> _loadUsers() async {
    final users = await MyPreferences.getUsers();
    setState(() {
      _users = users.reversed.toList();
    });
  }

  void _toggleUserSelection(int userId) {
    setState(() {
      if (_selectedUserIds.contains(userId)) {
        _selectedUserIds.remove(userId);
      } else {
        _selectedUserIds.add(userId);
      }
    });
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      _selectAll =
          value ?? false; // Assurez-vous de gérer le cas où value est null
      if (_selectAll) {
        _selectedUserIds = _users.map((user) => user.id).toList();
      } else {
        _selectedUserIds.clear();
      }
    });
  }

  void _deleteSelectedUsers() async {
    setState(() {
      _users.removeWhere((user) => _selectedUserIds.contains(user.id));
      _selectedUserIds.clear();
      _saveUsersToPrefs(_users);
      _selectAll =
          false; // Réinitialiser la sélection globale après suppression
    });
  }

  Future<void> _saveUsersToPrefs(List<User> users) async {
    await MyPreferences.clearUsers(); // Efface tous les utilisateurs actuels
    for (var user in users) {
      await MyPreferences.addUser(user); // Ajoute chaque utilisateur à nouveau
    }
  }

  List<User> filterUsersBySignStatus(List<User> users, String dropdownType) {
    List<User> usersFilters = [];
    if (dropdownType == "Active") {
      usersFilters = users.where((user) => user.isSign == true).toList();
    }
    if (dropdownType == "En cours") {
      usersFilters = users.where((user) => user.isSign == false).toList();
    }
    return usersFilters;
  }

  List<User> searchUsers(List<User> users, String search) {
    List<User> usersSearch = [];
    usersSearch = users.where((user) => user.name.contains(search)).toList();
    return usersSearch;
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
              onTap: () =>!widget.isReturn? Navigator.pop(context):Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) =>  const HomePage(),
                ),
                    (route) => false,
              ),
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
                      _users = searchUsers(_users, value);
                    } else {
                      _isSearch = false;
                      _loadUsers();
                    }
                  });
                },
                onTap: () {},
                onSuffixTap: () {
                  searchController.clear();
                  AllFunction().closeKeyboard(context);
                  setState(() => _isSearch = false);
                  _loadUsers();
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
                          ? _users.length
                          : filterUsersBySignStatus(_users, dropdownType)
                              .length)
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
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            SmolText(text: "Status: "),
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
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    gapPadding: 0,
                                    borderRadius: borderRadius_3,
                                    borderSide: BorderSide(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ),
                                value:
                                    dropdownType.isEmpty ? null : dropdownType,
                                onChanged: (String? newValue) {
                                  setState(() {
                                    dropdownType = newValue!;
                                    filterUsersBySignStatus(
                                        _users, dropdownType);
                                  });
                                },
                                items: status.map<DropdownMenuItem<String>>(
                                    (String value) {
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
                                    dropdownType = "";
                                    filterUsersBySignStatus(
                                        _users, dropdownType);
                                  });
                                },
                                child: const Icon(
                                    CupertinoIcons.xmark_circle_fill),
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const Expanded(child: SizedBox()),
                GestureDetector(
                  onTap: _deleteSelectedUsers,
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
                    width: MediaQuery.of(context).size.width * 0.263,
                    child: SmolText(
                      text: 'Noms',
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.17,
                    child: SmolText(
                      text: 'Numéros',
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.223,
                    child: SmolText(
                      text: 'Département',
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.134,
                    child: SmolText(
                      text: 'Post',
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.08,
                    child: SmolText(
                      text: 'Status',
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
              itemCount: dropdownType == ""
                  ? _users.length
                  : filterUsersBySignStatus(_users, dropdownType).length,
              itemBuilder: (context, index) {
                final user = dropdownType == ""
                    ? _users[index]
                    : filterUsersBySignStatus(_users, dropdownType)[index];
                return Column(
                  children: [
                    CheckboxListTile(
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Row(
                        children: [
                          if (user.imagePath.isNotEmpty)
                            CircleAvatar(
                              backgroundImage: MemoryImage(AllFunction().stringToUint8List(user.imagePath)),
                            ),
                          sizedBox2,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                width:
                                    MediaQuery.of(context).size.width * 0.263 -
                                        50,
                                child: SmolText(
                                  text: user.name[0].toUpperCase() +
                                      user.name.substring(1).toLowerCase(),
                                ),
                              ),
                              SmolText(
                                text: user.lastName,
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
                              text: user.number[0].toUpperCase() +
                                  user.number.substring(1).toLowerCase(),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.223,
                            child: SmolText(
                              text: user.department[0].toUpperCase() +
                                  user.department.substring(1).toLowerCase(),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.134,
                            child: SmolText(
                              text: user.post[0].toUpperCase() +
                                  user.post.substring(1).toLowerCase(),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.only(
                                left: 10, top: 5, bottom: 5, right: 10),
                            width: MediaQuery.of(context).size.width * 0.08,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: borderRadius_3,
                              color: user.isSign
                                  ? Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withOpacity(0.2)
                                  : const Color(0xffd0a45c).withOpacity(0.2),
                            ),
                            child: BoldText(
                              text: user.isSign ? "Active" : "En cours",
                              size: 16,
                              color: user.isSign
                                  ? Theme.of(context).colorScheme.primary
                                  : const Color(0xffd0a45c),
                            ),
                          ),
                        ],
                      ),
                      value: _selectedUserIds.contains(user.id),
                      secondary: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditUserPage(user: user),
                              ),
                            ),
                            child: const Icon(CupertinoIcons.pencil),
                          ),
                          sizedBox2,
                          PopupMenuButton<int>(
                            shape: RoundedRectangleBorder(
                                borderRadius: borderRadius_3),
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
                                      margin: const EdgeInsets.only(
                                          top: 5, bottom: 5),
                                      child: SmolText(text: initMenu[index]),
                                    ),
                                    const Lign(indent: 0, endIndent: 0),
                                  ],
                                ),
                              ),
                            ),
                            onSelected: (value) async {
                              if (value == 0) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailUserPage(user: user),
                                  ),
                                );
                              } else if (value == 1 ) {
                                if(user.isSign) {
                                  showDialogPay(context, user);
                                }else{
                                  final snackBar = SnackBar(
                                    backgroundColor: Theme.of(context).colorScheme.onSecondary,
                                    content:
                                    SmolText(text: 'Status Incorrecte !!!'),
                                  );

                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                }
                              } else if (value == 2) {
                                MyPreferences.removeUser(user.id);
                                _loadUsers();
                              }
                            },
                            child: const Icon(
                              CupertinoIcons.ellipsis_vertical,
                            ),
                          ),
                        ],
                      ),
                      onChanged: (bool? value) {
                        if (value != null) {
                          _toggleUserSelection(user.id);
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
}
