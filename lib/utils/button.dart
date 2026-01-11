import "package:flutter/material.dart";


class Button extends StatelessWidget {
  String title;

  Button({
    super.key,
    required this.title,
  });


  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){},
      child: Text(title,
        style:TextStyle(
          fontWeight: FontWeight.bold,
        )
        ),
      );
  }
}