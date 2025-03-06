import 'package:flutter/material.dart';

class TabTitleContainer extends StatelessWidget {
  const TabTitleContainer(
      {super.key,
        required this.child,
        required this.width,
        this.bkgColor});
  final Widget child;
  final double width;
  final Color? bkgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(10),
      height: 60,
      width: width,
      decoration: BoxDecoration(
        color: bkgColor ?? Theme.of(context).colorScheme.primary,
        border: Border(
          left: BorderSide(
            color: Colors.white30,
            width: 1,
          ),
        ),
      ),
      child: child,
    );
  }
}