import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/core/widgets/card_widget.dart';
import 'package:kallisto/features/models/place_model.dart';
import 'package:kallisto/features/view/map/map_detailed_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<PlaceModel> places;

  const SearchScreen({super.key, required this.places});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final FocusNode _focusNode = FocusNode();

  List<PlaceModel> filteredPlaces = [];

  bool showList = false;

  @override
  void initState() {
    super.initState();

    /// Initially show all places
    filteredPlaces = widget.places;

    _focusNode.addListener(() {
      setState(() {
        showList = _focusNode.hasFocus;
      });
    });
  }

  /// SEARCH FUNCTION
  void searchPlace(String? value) {
    final query = value?.trim().toLowerCase() ?? "";

    setState(() {
      if (query.isEmpty) {
        filteredPlaces = widget.places;
      } else {
        filteredPlaces = widget.places.where((place) {
          final combined = "${place.name} ${place.gate} ${place.distance}"
              .toLowerCase();

          return combined.contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            /// SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.white,
                    ),
                  ),

                  const SizedBox(width: 5),

                  Expanded(
                    child: TextField(
                      focusNode: _focusNode,
                      onChanged: (value) => searchPlace(value),
                      style: const TextStyle(color: AppColors.white),
                      decoration: InputDecoration(
                        hintText: "Where do you want to go?",
                        hintStyle: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                        filled: true,
                        fillColor: AppColors.card,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: AppColors.primary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: filteredPlaces.isEmpty
                    ? const Center(
                        child: Text(
                          "No results found",
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: filteredPlaces.length,
                        itemBuilder: (context, index) {
                          final place = filteredPlaces[index];

                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailSearchScreen(),
                                ),
                              );
                            },
                            child: PlaceCard(
                              title: place.name,
                              distance: place.distance,
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
