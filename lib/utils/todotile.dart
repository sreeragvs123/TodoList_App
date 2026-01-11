import "package:flutter/material.dart";



class TodoTile extends StatelessWidget {

  final String taskName;
  final bool taskCompleted;
  Function(bool?)? onChanged;


  TodoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left:20,right:20,top:25),//will add Padding Outside the Container
      child: Container(
        padding : EdgeInsets.all(24),//will add Padding within the Container
        decoration : BoxDecoration(
          color: const Color.fromARGB(255, 255, 217, 102),
          borderRadius: BorderRadius.circular(10),
        ),
        child : Row(//to add mutiple widgets in a row
          children: [
            Checkbox(value: taskCompleted, onChanged: onChanged),
            Text(taskName,
              style: TextStyle(
              fontWeight: FontWeight.w500,
              decoration: taskCompleted ? TextDecoration.lineThrough:TextDecoration.none,
            )),
          ],
        ),
      ),
    );
  }
}