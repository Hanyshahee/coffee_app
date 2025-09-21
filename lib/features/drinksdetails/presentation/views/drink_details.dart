import 'package:coffeeapp/core/models/model_drinks.dart';
import 'package:coffeeapp/features/drinksdetails/presentation/views/widgets/quntity_widgets.dart';
import 'package:coffeeapp/features/drinksdetails/presentation/views/widgets/toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DrinkDetails extends StatefulWidget {
  const DrinkDetails({super.key});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  final PageController _controller = PageController(viewportFraction: 0.50 );
  double _currentpage = 0;

  @override
  void initState() {
    _controller.addListener((){
      setState(() {
        _currentpage = _controller.page ?? 1;
      });
    });
    super.initState();
  }
  int selectedindex = 0;
  final drinks = DrinkModel.drinks;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 80,
              right: 5,
              left: 5,
              child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(drinks[_currentpage.round()].name),
                  Text(drinks[_currentpage.round()].title)
                ],
              ),
              Text(drinks[_currentpage.round()].price)
            ],
          )),
          SizedBox(
            height: 150.h,
          ),

          PageView.builder(
            controller: _controller,
              itemCount: drinks.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context ,index){
                final scale =  (1- ( _currentpage - index).abs()*1);
                final translatY = (_currentpage - index).abs()*40;
            return Transform.translate(
              offset: Offset(translatY, 0),
              child: Transform.scale(
                scale: scale.clamp(0.5, 1.0),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: 200.h,
                        ),
                        Center(
                          child: Padding(
                            padding:  EdgeInsets.only(top: 200.r),
                            child: Image.asset( drinks [index].image,height: 400.h,
                            fit: BoxFit.contain,),
                          ),
                        ),
                        Positioned(
                            right: 0,
                            left: 0,
                            bottom: 25,
                            child: Container(
                          width: 70.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.shade700,
                                blurRadius: 80.r,
                                spreadRadius: 33.r
                              )
                            ]
                          ),
                        ))
                      ],
                    )
              
                  ],
                ),
              ),
            );
          }),
          ///multi selection
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index){
                    return GestureDetector(
                      onTap: (){
                        setState(() {
                          selectedindex = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black87),
                            color: selectedindex == index? Colors.orange:Colors.white,

                            shape: BoxShape.circle

                        ),

                        child:Icon(Icons.align_vertical_center_sharp,
                          color: selectedindex == index ? Colors.white:Colors.black54,) ,),
                    );
                  }),
                ),
                SizedBox(height: 30.h,),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                   Expanded(child: Toggle()),
                  SizedBox(width: 10.w,),
                  Expanded(child: QuntityWidgets())

                ] ),


              ],
            ),
          ),

        ],
      )
    );
  }
}
