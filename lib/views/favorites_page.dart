import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/dictionary_controller.dart';
import 'word_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DictionaryController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favorites",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple, // Consistent color theme
      ),
      body: controller.favorites.isEmpty
          ? Center(
              child: Text(
                "No favorites yet!",
                style: TextStyle(
                    fontSize: 18, color: Colors.deepPurple, fontWeight: FontWeight.bold),
              ),
            )
          : ListView(
              children: controller.favorites.map((word) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12),
                    title: Text(
                      word,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    trailing: Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    onTap: () {
                      Map<String, dynamic>? wordData = controller.history.firstWhere(
                        (w) => w['word'] == word,
                        orElse: () => {},
                      );

                      if (wordData.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WordDetailsScreen(wordData: wordData),
                          ),
                        );
                      }
                    },
                  ),
                );
              }).toList(),
            ),
    );
  }
}
