import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/dictionary_controller.dart';

class WordDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> wordData;

  const WordDetailsScreen({super.key, required this.wordData});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DictionaryController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          wordData['word'],
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,  // Colorful background for the app bar
        actions: [
          IconButton(
            icon: Icon(
              controller.favorites.contains(wordData['word'])
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.pinkAccent, // Favorite icon color
            ),
            onPressed: () {
              controller.toggleFavorite(wordData['word']);
            },
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        color: Colors.purple.shade50, // Background color for the body
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Definition:'),
              _buildSectionContent(wordData['meaning']),
              SizedBox(height: 10),
              _buildSectionTitle('Part of Speech:'),
              _buildSectionContent(wordData['partOfSpeech']),
              SizedBox(height: 10),
              _buildSectionTitle('Example:'),
              _buildSectionContent(wordData['example']),
              SizedBox(height: 10),
              _buildSectionTitle('Synonyms:'),
              _buildSectionContent(wordData['synonyms']),
              SizedBox(height: 10),
              _buildSectionTitle('Antonyms:'),
              _buildSectionContent(wordData['antonyms']),

              SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    controller.speakWord(wordData['word']);
                  },
                  icon: Icon(Icons.volume_up, color: Colors.white,) ,
                  
                  label: Text("Pronounce"),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white, backgroundColor: Colors.deepPurple, // Text color
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build section titles
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: Colors.deepPurple, // Section title color
      ),
    );
  }

  // Function to build section content
  Widget _buildSectionContent(String content) {
    return Text(
      content,
      style: TextStyle(
        fontSize: 16,
        color: Colors.black87, // Text color for content
      ),
    );
  }
}
