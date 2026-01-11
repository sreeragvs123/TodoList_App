import "package:flutter/material.dart";
import "package:todoapp/utils/button.dart";



class DialogBox extends StatelessWidget {
  const DialogBox({super.key});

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
              controller: TextEditingController(),
              decoration: InputDecoration(
                hintText: "Add new task ",
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Button(title :"Sumit"),
                SizedBox(width:10),
                Button(title :"Cancel"),
              ],
            ),
            
          ],
        )
      ),
    );
  }
}