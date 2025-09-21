import 'package:flutter/material.dart';
class QuntityWidgets extends StatefulWidget {
  const QuntityWidgets({super.key});


  @override
  State<QuntityWidgets> createState() => _QuntityWidgetsState();
}

class _QuntityWidgetsState extends State<QuntityWidgets> {
  int number = 1;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),


      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
                onTap: (){
                  setState(() {
                 if (  number >1){
                   number --;
                 }
                  });
                },
                child: Text("-",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),)),
            Text(number.toString(),style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),),
            GestureDetector(
              onTap: (){
                setState(() {
                  number ++;
                });
              },
                child: Text("+",style: TextStyle(fontSize: 30,fontWeight: FontWeight.w400),))
          ],
        ),
      ),
    );
  }
}
