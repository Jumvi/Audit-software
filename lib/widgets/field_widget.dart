import 'package:flutter/cupertino.dart';
import 'package:ngoka_software/widgets/my_text_field.dart';
import 'package:ngoka_software/widgets/smol_text.dart';

import '../models/functions.dart';

Widget fieldWidget({
  required BuildContext context,
  required TextEditingController controller,
  required String title,
  required String placeholder,
  Function(String value)? onChanged,
}
) {
  return Row(
    children: [
      SmolText(text: title),
      const Expanded(child: SizedBox()),
      SizedBox(
        width: 250,
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: textField(
            context: context,
            alignment: TextAlign.center,
            controller: controller,
            placeholder: placeholder,
            prefix: const Padding(
              padding: EdgeInsets.only(top: 0.0, bottom: 0.0),
              child: SizedBox(
                height: 30,
              ),
            ),
            onEditingComplete: () {
              AllFunction().closeKeyboard(context);
            },
            onChanged: onChanged,
            number: true,
          ),
        ),
      ),
    ],
  );
}
