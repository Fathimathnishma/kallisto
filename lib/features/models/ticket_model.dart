class TicketModel {
  final String from;
  final String to;
  final String date;
  final String time;
  final String airline;
  final int price;
  final String status;

  TicketModel({
    required this.from,
    required this.to,
    required this.date,
    required this.time,
    required this.airline,
    required this.price,
    required this.status,
  });
}

List<TicketModel> tickets = [
  TicketModel(
    from: "Calicut",
    to: "Dubai",
    date: "12 Mar 2026",
    time: "10:30 AM",
    airline: "Emirates",
    price: 25000,
    status: "Confirmed",
  ),
  TicketModel(
    from: "Kochi",
    to: "Bangalore",
    date: "15 Mar 2026",
    time: "02:00 PM",
    airline: "IndiGo",
    price: 4500,
    status: "Pending",
  ),
  TicketModel(
    from: "Delhi",
    to: "Mumbai",
    date: "20 Mar 2026",
    time: "06:45 PM",
    airline: "Air India",
    price: 7000,
    status: "Confirmed",
  ),
];
