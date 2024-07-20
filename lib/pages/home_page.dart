import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/generated/assets.dart';
import 'package:ngoka_software/pages/menu_page/add_user_page.dart';
import 'package:ngoka_software/pages/menu_page/history_page.dart';
import 'package:ngoka_software/pages/menu_page/users_page.dart';
import 'package:ngoka_software/pages/other_menu/about_page.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:ngoka_software/widgets/variables.dart';
import 'package:provider/provider.dart';

import '../theme/theme_provider.dart';
import '../widgets/lign.dart';
import '../widgets/my_button.dart';
import 'other_menu/storage_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: false,
        title: BoldText(text: "Ngoka SoftWare"),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, provider, child) {
              bool theme = provider.currentTheme;
              return Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Row(
                  children: [
                    SmolText(text: theme ? "Claire" : "Sombre"),
                    sizedBox2,
                    GestureDetector(
                      onTap: () => provider.changeTheme(!theme),
                      child: Icon(
                        theme
                            ? CupertinoIcons.brightness_solid
                            : CupertinoIcons.moon,
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 80),
        child: Flex(
          direction: Axis.horizontal,
          children: [
            homeItem(context),
            sizedBox2,
            sizedBox2,
            homeImageSplash(context),
          ],
        ),
      ),
    );
  }
}

Widget homeImageSplash(context) {
  return Expanded(
    child: Center(
      child: SizedBox(
        width: 500,
        child: Image.asset(Assets.assetsLogo),
      ),
    ),
  );
}

Widget homeItem(context) {
  List<String> initMenu = [
    "Statistiques",
    "A propos",
  ];

  return Center(
    child: Container(
      width: 500,
      height: 500,
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  MyButton(
                      onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddUserPage(),
                            ),
                          ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Icon(
                            CupertinoIcons.add,
                            color: Theme.of(context).colorScheme.background,
                          ),
                        ),
                      ]),
                  sizedBox,
                  SmolText(text: "Ajouter"),
                  SmolText(text: "Travailleur"),
                ],
              ),
              const SizedBox(width: 60),
              Column(
                children: [
                  MyButton(
                      onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  UsersPage(),
                            ),
                          ),
                      isPrimary: false,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Icon(
                            CupertinoIcons.person_3_fill,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ]),
                  sizedBox,
                  SmolText(text: "Travailleurs")
                ],
              ),
            ],
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  MyButton(
                      onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HistoryPage(),
                            ),
                          ),
                      isPrimary: false,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Icon(
                            CupertinoIcons.calendar_today,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ]),
                  sizedBox,
                  SmolText(text: "Historique"),
                  SmolText(text: "de Paie"),
                ],
              ),
              const SizedBox(width: 60),
              Column(
                children: [
                  MyButton(isPrimary: false, children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: PopupMenuButton<int>(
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
                          if (value == 0) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const StoragePage(),
                              ),
                            );
                          }else if(value == 1){
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AboutPage(),
                              ),
                            );
                          }
                        },
                        child: Icon(
                          CupertinoIcons.line_horizontal_3,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ]),
                  sizedBox,
                  SmolText(text: "Menus")
                ],
              ),
            ],
          )
        ],
      ),
    ),
  );
}
