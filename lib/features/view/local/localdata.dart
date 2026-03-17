import 'package:kallisto/features/models/place_model.dart';

List<PlaceModel> gateList = [
  PlaceModel(name: "Gate 1A", distance: "500 m away", gate: "1A"),
  PlaceModel(name: "Gate 1C", distance: "700 m away", gate: "1C"),
  PlaceModel(name: "Gate 2B", distance: "900 m away", gate: "2B"),
  PlaceModel(name: "Gate 3A", distance: "1 km away", gate: "3A"),
];
List<PlaceModel> shoppingList = [
  PlaceModel(name: "Zara Store", distance: "900 m away", gate: "2A"),
  PlaceModel(name: "Balenciaga Store", distance: "1.5 km away", gate: "2C"),
  PlaceModel(name: "Nike Store", distance: "850 m away", gate: "3A"),
  PlaceModel(name: "Adidas Store", distance: "1 km away", gate: "3B"),
];
List<PlaceModel> storeList = [
  PlaceModel(name: "McDonald's", distance: "1.2 km away", gate: "4A"),
  PlaceModel(name: "Starbucks", distance: "950 m away", gate: "2B"),
  PlaceModel(name: "KFC", distance: "1.1 km away", gate: "3C"),
  PlaceModel(name: "Subway", distance: "1 km away", gate: "1B"),
];
List<PlaceModel> atmList = [
  PlaceModel(name: "HDFC Bank ATM", distance: "700 m away", gate: "1A"),
  PlaceModel(name: "SBI ATM", distance: "850 m away", gate: "2D"),
  PlaceModel(name: "ICICI Bank ATM", distance: "1 km away", gate: "3A"),
  PlaceModel(name: "Axis Bank ATM", distance: "950 m away", gate: "2C"),
];
List<PlaceModel> places = [
  ...gateList,
  ...shoppingList,
  ...storeList,
  ...atmList,
];
