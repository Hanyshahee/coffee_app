import 'package:coffeeapp/core/models/model_drinks.dart';
import 'package:coffeeapp/features/home/presentation/views/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(

        padding:  EdgeInsets.all(10.r),
        child: Column(

          children: [
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount:  DrinkModel.drinks.length,
                  itemBuilder: (context ,index){
                  final drink = DrinkModel.drinks[index];
                return AnimatedBuilder(
                  animation: controller,
                  builder: (context,child){
                    double offset =0;
                    if(controller.hasClients){
                      offset =controller.offset / 100 -index;
                    }
                    offset = offset.clamp(0, 1);
                    return  Transform.scale(
                      scale: 1 - (offset * 0.2),
                      child: GestureDetector(
                        onTap: (){
                          context.push('/drinkdetails');
                        },
                        child: HomeBody(image: drink.image,
                            name: drink.name,
                            title: drink.title),
                      ),
                    );

                  },
                ) ;
              }),
            )

          ],
        ),
      ),
    );
  }
}
