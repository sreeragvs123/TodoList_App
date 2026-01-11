import "package:flutter/material.dart";
import "package:todoapp/utils/todotile.dart";
import "package:todoapp/utils/dialogbox.dart";




class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  final myController = TextEditingController();

  //list of Todo Tassks
  List TodoData =[
    ["Make a diary",false],
    ["Make a note",false],
  ];

  void addNewTask(){
    setState(() {
      TodoData.add([myController.text,false]);
      myController.clear();
    });
    Navigator.pop(context);
  }
  
  void createNewTask(BuildContext context){
    showDialog(
      context: context,
      builder: (_){
        return DialogBox(
          controller: myController,
          onSave: ()=>addNewTask(),
        );
      });

  }

  //checkbox was tapped
  void checkBoxTapped(bool? value,int index){
    setState(() {
      TodoData[index][1] = ! TodoData[index][1];
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar : AppBar(
        title: Text('TO DO',
        style : TextStyle(
          fontWeight : FontWeight.w900
        )),
        elevation: 100,
        backgroundColor: const Color.fromARGB(255, 255, 217, 102),
        centerTitle: true,
      ),


    floatingActionButton: FloatingActionButton(
      backgroundColor: Colors.amberAccent,
      onPressed:()=>createNewTask(context),
      
      child:Icon(Icons.add),
    ),


      body : ListView.builder(
        itemCount: TodoData.length,
        itemBuilder: (context,index){
          return TodoTile(
            taskName: TodoData[index][0],
            taskCompleted: TodoData[index][1],
            onChanged: (value) => checkBoxTapped(value,index));
        },
      )
    );


  }
}

