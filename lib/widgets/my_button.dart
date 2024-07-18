import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ngoka_software/widgets/variables.dart';

class MyButton extends StatelessWidget {
  MyButton({
    super.key,
    this.onTap,
    required this.children,
    this.isPrimary = true,
    this.color,
    this.left = 10.0,
    this.right = 10.0,
    this.top = 8.0,
    this.bottom = 8.0,
  });

  final Function()? onTap;
  final List<Widget> children;
  bool isPrimary;
  Color? color;

  double left;
  double right;
  double top;
  double bottom;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            EdgeInsets.only(left: left, top: top, right: right, bottom: bottom),
        decoration: isPrimary
            ? BoxDecoration(
                borderRadius: borderRadius_2,
                color: color ?? Theme.of(context).colorScheme.primary,
              )
            : BoxDecoration(
                borderRadius: borderRadius_2,
                border: Border.all(
                  width: 0.5,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: children),
      ),
    );
  }
}
