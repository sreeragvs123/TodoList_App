import "package:flutter/material.dart";


class Button extends StatelessWidget {
  String title;
  VoidCallback onPressed;

  Button({
    super.key,
    required this.title,
    required this.onPressed,
  });


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(title,
        style:TextStyle(
          fontWeight: FontWeight.bold,
        )
        ),
      );
  }
}