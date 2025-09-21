class DrinkModel{
  final String image;
  final String name;
  final String title;
  final String price;
  DrinkModel({
    required this.image,
    required this.name,
    required this.title,
    required this.price

});
  static List<DrinkModel> drinks =[
    DrinkModel(image: "assets/drinks/Chocolate.png",
        name: "milkshake",
        title: "20 flavors of your drinks",
        price: "45"),
    DrinkModel(image: "assets/drinks/carmel.png",
        name: "carmel",
        title: "20 flavors of your drinks",
        price: "75"),
    DrinkModel(image: "assets/drinks/Banana.png",
        name: "Banana",
        title: "20 flavors of your drinks",
        price: "70"),
    DrinkModel(image: "assets/drinks/Strawberry.png",
        name: "Strawberry",
        title: "20 flavors of your drinks",
        price: "50"),
    DrinkModel(image: "assets/drinks/Salted Caramel.png",
        name: "Salted Caramel",
        title: "20 flavors of your drinks",
        price: "60"),
    DrinkModel(image: "assets/drinks/Brownie Island.png",
        name: " Brownie Island",
        title: "20 flavors of your drinks",
        price: "100"),
    DrinkModel(image: "assets/drinks/Peanut Butter.png",
        name: "Peanut Butter",
        title: "20 flavors of your drinks",
        price: "120")
  ];
}