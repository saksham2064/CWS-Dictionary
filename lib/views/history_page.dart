import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/dictionary_controller.dart';
import 'word_details_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DictionaryController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search History",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple, // Consistent color theme
      ),
      body: controller.history.isEmpty
          ? Center(
              child: Text(
                "No search history available",
                style: TextStyle(
                    fontSize: 18, color: Colors.deepPurple, fontWeight: FontWeight.bold),
              ),
            )
          : ListView(
              children: controller.history.map((wordData) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12),
                    title: Text(
                      wordData['word'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    trailing: Icon(
                      Icons.history,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WordDetailsScreen(wordData: wordData),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
    );
  }
}
