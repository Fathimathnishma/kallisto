class HotelModel {
  final String name;
  final String image;
  final double rating;
  final int price;
  final String distance;
  final String location;
  final String description;

  HotelModel({
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    required this.distance,
    required this.location,
    required this.description,
  });
}

List<HotelModel> hotels = [
  HotelModel(
    name: "The Grand Palace",
    image: "assets/hotel1.jpg",
    rating: 4.8,
    price: 2500,
    distance: "1.2 km away",
    location: "Calicut",
    description: "A luxury hotel with premium rooms, pool, and city view.",
  ),
  HotelModel(
    name: "Sea View Resort",
    image: "assets/hotel2.jpg",
    rating: 4.6,
    price: 3200,
    distance: "500 m away",
    location: "Kozhikode Beach",
    description: "Enjoy beachside rooms with beautiful sunset views.",
  ),
  HotelModel(
    name: "Royal Stay Inn",
    image: "assets/hotel3.jpg",
    rating: 4.5,
    price: 1800,
    distance: "2 km away",
    location: "Malappuram",
    description: "Comfortable and budget-friendly stay with modern amenities.",
  ),
  HotelModel(
    name: "City Comfort Hotel",
    image: "assets/hotel4.jpg",
    rating: 4.7,
    price: 2100,
    distance: "800 m away",
    location: "Kochi",
    description: "Located in the heart of the city with easy access to shops.",
  ),
  HotelModel(
    name: "Luxury Suites",
    image: "assets/hotel5.jpg",
    rating: 4.9,
    price: 4500,
    distance: "1.5 km away",
    location: "Bangalore",
    description: "Premium suites with top-class service and facilities.",
  ),
];
