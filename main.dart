import 'package:flutter/material.dart';
void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:const HomePage(),
    );
  }
}
class HomePage extends StatelessWidget{
  const HomePage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Column and Row Layout',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body:Column(
        mainAxisAlignment:MainAxisAlignment.spaceAround,
        children:[
          Row(
            mainAxisAlignment:MainAxisAlignment.spaceEvenly,
            children:[
              buildBox(Colors.red,"1"),
              buildBox(Colors.green,"2"),
              buildBox(Colors.blue,"3"),
            ],
          ),
          Container(
            height:80,
            width:250,
            color:Colors.orange,
            alignment:Alignment.center,
            child:const Text("Large Container",
              style:TextStyle(
                  fontSize:20,
                  color:Colors.white,
                  fontWeight:FontWeight.bold),
            ),
          ),
          Row(
            mainAxisAlignment:MainAxisAlignment.spaceEvenly,
            children:[
              buildBox(Colors.purple,"Left"),
              buildBox(Colors.pinkAccent,"Right"),
            ],
          ),
        ],
      ),
    );
  }
  Widget buildBox(Color color,String text){
    return Container(
      height:60,
      width:60,
      alignment:Alignment.center,
      color:color,
      child:Text(text,
        style:const TextStyle(
          color:Colors.white,
          fontWeight:FontWeight.bold,
        ),
      ),
    );
  }
}
