import 'package:flutter/material.dart';

// class du widget qui possede le text en normal et la police normale pour la plus par des texts dans l'apps
// ignore: must_be_immutable
class SmolText extends StatelessWidget {
  SmolText({
    super.key,
    this.color,
    this.maxLines,
    this.size,
    this.textAlign,
    this.decoration,
    required this.text,
  });
  final String? text;
  Color? color ;
  int? maxLines ;
  TextAlign? textAlign;
  double? size;
  TextDecoration? decoration = TextDecoration.none;
  @override
  Widget build(BuildContext context) {
    return Text(
      text!,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: size,
        fontFamily: 'Figtree',
        letterSpacing: 0,
        color: color,
        decoration: decoration,
        fontWeight: FontWeight.normal,
      ),
      textAlign: textAlign,
    );
  }
}
