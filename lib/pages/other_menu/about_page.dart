import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ngoka_software/widgets/bold_text.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import '../../../models/class_manager/pay_manager.dart';
import '../../../models/class_manager/user_manager.dart';
import '../../../models/preferences_manager/shared_preferences.dart';
import '../../../widgets/variables.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
                  BoldText(text: "A propos",size: 16),
                  SmolText(
                    text: about_1,
                    textAlign: TextAlign.center,
                  ),
                  sizedBox,
                  sizedBox,
                  BoldText(text: "Fonctionnalités principales",size: 16),
                  sizedBox,
                  SmolText(
                    text: about_2,
                  ),
                  sizedBox,
                  sizedBox,
                  BoldText(text: "Pourquoi choisir notre application ?",size: 16),
                  sizedBox,
                  SmolText(
                    text: about_3,
                  ),
                  sizedBox,
                  sizedBox,
                  BoldText(text: "Contact du développement",size: 16),
                  sizedBox,
                  SmolText(
                    text: about_4,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
