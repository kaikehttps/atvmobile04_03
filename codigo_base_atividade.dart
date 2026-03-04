import 'package:flutter/material.dart';

class TouristCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String description; // Short description of the tourist destination
  final List<String> locations = [];


  TouristCard({
    Key? key,
    required this.name = name;
    required this.imageUrl = imageUrl;
    required this.description = description;
    required this.locations = [];
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Card(
      elevationChannel: Colors.white, // Adds a subtle shadow
      margin: 20.0, // Adds some space around the card
      child: Padding(
        padding: 20.0,
        child: //  Container to hold the main content. We'll use a styled image here.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.image(
                image: Image.network(imageUrl),
                crop: Size.fit,
              ),
              //  Optional: Add a more detailed description below the image.
            ],
          ),
        ),
      ),
    );
  }
}

// Example Usage (in a widget)
void main() {
  runApp(
    ElevatedButton(
      onPressed: () {
        // Create a TouristCard instance
        final touristCard = TouristCard(name: 'Paris', imageUrl: 'https://example.com/paris.jpg', description: 'A beautiful city, full of art and history.');

        // Render the tourist card in your main widget.  This shows how to use it.
        print('Tourist Card created: $touristCard');
      },
    ),
  );
}
