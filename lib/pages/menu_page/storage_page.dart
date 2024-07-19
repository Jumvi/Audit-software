import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ngoka_software/widgets/my_button.dart';
import 'package:ngoka_software/widgets/smol_text.dart';
import 'package:provider/provider.dart';

import '../../generated/assets.dart';
import '../../models/class_manager/pay_manager.dart';
import '../../models/class_manager/user_manager.dart';
import '../../models/preferences_manager/ProviderManager.dart';
import '../../models/preferences_manager/shared_preferences.dart';
import '../../widgets/bold_text.dart';
import '../../widgets/variables.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class StoragePage extends StatefulWidget {
  const StoragePage({super.key});

  @override
  State<StoragePage> createState() => _StoragePageState();
}

class _StoragePageState extends State<StoragePage> {
  bool _isChecked = false;
  List<Pay> _pays = [];
  List<User> _users = [];
  List<User> _usersTrue = [];
  List<User> _usersFalse = [];

  @override
  void initState() {
    _loadUsers();
    _loadPays();
    super.initState();
  }

  Future<void> _loadPays() async {
    final pays = await MyPreferences.getPaysPerson();
    setState(() {
      _pays = pays;
    });
  }

  Future<void> _loadUsers() async {
    final users = await MyPreferences.getUsers();
    setState(() {
      _users = users.reversed.toList();
      filterUsersBySignStatus(_users);
    });
  }

  filterUsersBySignStatus(List<User> users) {
    setState(() {
      _usersTrue = users.where((user) => user.isSign == true).toList();
      _usersFalse = users.where((user) => user.isSign == false).toList();
    });
  }

  //remove item from cart method
  showDialogConfirm() {
    //show a dialog box to ask user to confirm to remove from cart
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        surfaceTintColor: Theme.of(context).colorScheme.inversePrimary,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius_2,
        ),
        content: SmolText(text: "Etez-vous sûre de vouloir vider le stockage ?"),
        actions: [
          //cancel button
          MaterialButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: SmolText(text:"Annuler"),
          ),

          //yes button
          MaterialButton(
            onPressed: () async => Navigator.of(context).pop(true),
            child:
            SmolText(text: "Vider", color: Colors.red),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    List<ChartData> getChartData() {
      final List<ChartData> chartData = [
        ChartData('Travailleurs : ${_users.length}', _users.length),
        ChartData('Travailleurs valides : ${_usersTrue.length}', _usersTrue.length),
        ChartData('Travailleurs non valides : ${_usersFalse.length}', _usersFalse.length),
        ChartData('Payements : ${_pays.length}', _pays.length),
      ];
      return chartData;
    }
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
                  SmolText(text: "Statistiques"),
                  SizedBox(
                    width: double.infinity,
                    child: SfCircularChart(
                      borderWidth: 2,
                      palette: const [
                        Colors.deepOrange,
                        Colors.teal,
                        Color(0xFFDCDB4C),
                        Colors.orange
                      ],
                      legend: const Legend(
                        padding: 5,
                        isVisible: true,
                        position: LegendPosition.auto,
                        toggleSeriesVisibility: true,
                      ),
                      series: <CircularSeries>[
                        PieSeries<ChartData, String>(
                          dataSource: getChartData(),
                          xValueMapper: (ChartData data, _) => data.category,
                          yValueMapper: (ChartData data, _) => data.value,
                          dataLabelMapper: (ChartData data, _) =>
                              '${data.value}',
                          dataLabelSettings:
                              const DataLabelSettings(isVisible: true),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton:
          MyButton(onTap: ()=>showDialogConfirm().then((value){
            if(value){
              MyPreferences.clearUsers();
              MyPreferences.clearPays();
              _loadUsers();
              _loadPays();
            }
          }), color: Colors.red, children: [
        SmolText(
          text: "Vider le stockage",
          color: Theme.of(context).colorScheme.background,
        ),
        sizedBox2,
        Icon(
          CupertinoIcons.delete_solid,
          color: Theme.of(context).colorScheme.background,
        )
      ]),
    );
  }
}

class ChartData {
  ChartData(this.category, this.value);

  final String category;
  final int value;
}
