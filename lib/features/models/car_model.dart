class Car {
  final String name;
  final String type;
  final String image;
  final double rating;
  final int price;

  Car({
    required this.name,
    required this.type,
    required this.image,
    required this.rating,
    required this.price,
  });
}

List<Car> cars = [
  Car(
    name: "Mazda CX-3",
    type: "SUV",
    image: "assets/car4-b.png",
    rating: 5,
    price: 200,
  ),
  Car(
    name: "Buick Env",
    type: "SUV",
    image: "assets/car3-b.png",
    rating: 4.8,
    price: 200,
  ),
  Car(
    name: "Mazda 3",
    type: "Hatchback",
    image: "assets/car2-b.png",
    rating: 4.8,
    price: 100,
  ),
  Car(
    name: "Toyota Corolla",
    type: "Hatchback",
    image: "assets/car1-b.png",
    rating: 4.9,
    price: 110,
  ),
  Car(
    name: "Toyota Corolla",
    type: "Hatchback",
    image: "assets/car4-b.png",
    rating: 4.9,
    price: 110,
  ),
];
