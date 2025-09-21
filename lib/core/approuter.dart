import 'package:coffeeapp/features/drinksdetails/presentation/views/drink_details.dart';
import 'package:coffeeapp/features/home/presentation/views/home_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
static const KDrinkdetails ='/drinkdetails';


static final router = GoRouter(
            initialLocation: '/',
  routes: [
    GoRoute(path: "/",builder:(context,state)=> const HomeView() ),
    GoRoute(path:'/drinkdetails',builder: (context ,state) => const DrinkDetails() )
    
  ]



);

}