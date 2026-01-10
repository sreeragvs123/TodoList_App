import "package:flutter/material.dart";




class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : AppBar(
        title: Text('TO DO',
        style : TextStyle(
          fontWeight : FontWeight.w900
        )),
        backgroundColor: const Color.fromARGB(255, 255, 217, 102),
        centerTitle: true,

      ),
    );
  }
}