import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class HomeBody extends StatelessWidget {

  const HomeBody({super.key, required this.image, required this.name, required this.title});
  final String image;
  final String name;
  final String title;


  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 0.03.sh,horizontal: 0.09.sw),
          child: Container(
            width: 0.9.sw,
            height: 0.3.sh,
            child: Card(
                elevation:3 ,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r)
                ),
                color: Colors.white,
                child: Padding(
                  padding:  EdgeInsets.symmetric(
                      vertical: 0.08.sh,
                      horizontal: 0.025.sw
                  ),
                  child: Row(
                    children: [],
                  ),
                )
            ),
          ),
        ),
        Positioned(
            top: -0.012.sh,
            left: -0.09.sw,
            bottom:0.06.sh,
            right: 0.5.sw,

            child: Stack(
                alignment:Alignment.bottomCenter,
                children: [
                  Container(
                    width: 0.18.sw,
                    height: 0.025.sh,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        boxShadow:[
                          BoxShadow(
                            color: Colors.grey.shade900,
                            blurRadius: 30.r,
                            spreadRadius: 2.r,
                          )
                        ]

                    ),

                  ),

                  Image.asset(image,fit: BoxFit.contain,)

                ]
            )),
        Positioned(
            top: 0.09.sh,
            right: 0.09.sw,
            left: 0.5.sw,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),),
                Text(title,style: TextStyle(
                  fontSize: 12.sp,
                    fontWeight: FontWeight.normal
                ),)
              ],)),
        Positioned(
            top: 0.09.sh,
            right: 0.3.sw,

            child: Container(
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black54)
                ),

                child: Icon(Icons.arrow_forward,size: 16.sp,)))

      ],
    )
    ;
  }
}
