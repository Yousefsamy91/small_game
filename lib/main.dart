import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(MaterialApp(



    home: Scaffold(

backgroundColor: Colors.deepPurple,
appBar: AppBar(title: Text('game mode'),backgroundColor: Colors.deepPurpleAccent,),
      body:gameplay() ,


    ),


  ));


}

class gameplay extends StatefulWidget {
  const gameplay({super.key});

  @override
  State<gameplay> createState() => _gameplayState();
}

class _gameplayState extends State<gameplay> {
  int rightnum=1;
  int leftnum=2;


  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [

        Text(
          leftnum!=rightnum? 'حاول مرة اخري':'مبروك لقد فزت'
      ,style: TextStyle(fontSize: 40),),

        Row(children: [

           Expanded(
             child: Padding(
               padding: const EdgeInsets.all(15.0),
               child:  InkWell(onTap: (){ setState(() { rightnum=Random().nextInt(10);
               leftnum=Random().nextInt(8)+1;
               });   },child: Image(image: AssetImage('assets/images/image-$rightnum.png'),),

             ),
             ),
           ) ,
           Expanded(
           child: Padding(
             padding: const EdgeInsets.all(15.0),
             child: InkWell(onTap: (){setState(() {leftnum=Random().nextInt(8)+1;
             rightnum=Random().nextInt(10);
             });},child: Image(image: AssetImage('assets/images/image-$leftnum.png'),)),
           ),),



        ],)


      ],






    ));



  }
}
