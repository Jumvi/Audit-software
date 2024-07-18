import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/widgets/variables.dart';

Widget textField({
  required BuildContext context,
  required TextEditingController controller,
  required String placeholder,
  required Widget prefix,
  var maxLine  = 1,
  TextAlign alignment = TextAlign.start,
  required Function()? onEditingComplete,
  Function()? onTap,
  Function(String value)? onChanged,
   required bool number,
}) {
  return CupertinoTextField(
    controller: controller,
    maxLines: maxLine,
    minLines: 1,
    textAlign: alignment,
    decoration: BoxDecoration(
      border: Border.all(
        color: Theme.of(context).colorScheme.onSecondary,
      ),
      borderRadius: borderRadius_3,
    ),
    placeholder: placeholder,
    style: TextStyle(
      color: Theme.of(context).colorScheme.onSecondary,
      fontFamily: 'Figtree',
    ),
    placeholderStyle: TextStyle(
      color: Theme.of(context).colorScheme.onSecondary,
      fontSize: 14,
      fontFamily: 'Figtree',
      decoration: TextDecoration.none,
      letterSpacing: 0,
    ),
    keyboardType: number ? TextInputType.number:null,
    prefix: prefix,
    onEditingComplete: onEditingComplete,
    onTap: onTap,
    onChanged: onChanged,
  );
}
