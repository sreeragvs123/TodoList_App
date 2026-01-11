import "package:flutter/material.dart";
import "package:todoapp/pages/homepage.dart";
import "package:todoapp/utils/button.dart";



class DialogBox extends StatelessWidget {
  TextEditingController controller;
  VoidCallback onSave;

  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    });



  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.amber,
      content: Container(
        height: 130,
        width: 400,
        child :Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Add new task ",
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Button(title :"Sumit",onPressed :onSave),
                const SizedBox(width:10),
                Button(title :"Cancel",onPressed :() => Navigator.pop(context)),
              ],
            ),
            
          ],
        )
      ),
    );
  }
}