import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class Toggle extends StatefulWidget {
  const Toggle({super.key});

  @override
  State<Toggle> createState() => _ToggleState();
}

class _ToggleState extends State<Toggle> {
  bool isIced = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100.r),
        color: Colors.grey[400],
      ),
      child: Row(
        children: [
          _buildToggleSelection("Hot", !isIced),
          _buildToggleSelection("Iced", isIced)

        ],
      ),
    );
  }
  Widget _buildToggleSelection(label,bool selected ){
    return GestureDetector(
      onTap: (){
        setState(() {
         isIced = label == "Iced";
        });
      },
      child: AnimatedContainer(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        duration: Duration(seconds: 1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.r),
          color: selected? Colors.white : Colors.grey[400] ,
        ),
        child: Padding(
          padding:  EdgeInsets.all(10.0.r),
          child: Text(label),
        ),
      ),
    );
  }
}
