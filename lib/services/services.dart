import 'dart:convert';
import 'package:dictionary/database/database_helper.dart';
import 'package:http/http.dart' as http;

class DictionaryService {
  final String apiUrl = "https://api.dictionaryapi.dev/api/v2/entries/en/";

  Future<Map<String, dynamic>?> fetchWord(String word) async {
    print("Fetching word: $word"); // Debugging log

    // Offline Mode: Check local database first
    Map<String, dynamic>? storedWord = await DatabaseHelper.instance.getWord(word);
    if (storedWord != null) {
      print("Loaded from local database: $word");
      return storedWord;
    }

    try {
      final response = await http.get(Uri.parse('$apiUrl$word')).timeout(
        const Duration(seconds: 10), // Timeout set to prevent hanging requests
        onTimeout: () {
          print("Request timed out!");
          return http.Response('Error: Timeout', 408);
        },
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isEmpty) return null;

        final firstMeaning = data[0]['meanings'][0];

        final String meaning = firstMeaning['definitions'][0]['definition'] ?? "N/A";
        final String partOfSpeech = firstMeaning['partOfSpeech'] ?? "N/A";
        final String example = firstMeaning['definitions'][0]['example'] ?? "N/A";

        final List<String> synonymsList = List<String>.from(firstMeaning['synonyms'] ?? []);
        final List<String> antonymsList = List<String>.from(firstMeaning['antonyms'] ?? []);

        final String synonyms = synonymsList.isNotEmpty ? synonymsList.join(', ') : "None";
        final String antonyms = antonymsList.isNotEmpty ? antonymsList.join(', ') : "None";

        Map<String, dynamic> wordData = {
          "word": word,
          "meaning": meaning,
          "synonyms": synonyms,
          "antonyms": antonyms,
          "partOfSpeech": partOfSpeech,
          "example": example,
        };

        // Store in local database for offline access
        await DatabaseHelper.instance.insertWord(wordData);
        return wordData;
      } else {
        print("Error: Failed to fetch data (Status Code: ${response.statusCode})");
      }
    } catch (e) {
      print("Error fetching word: $e");
    }

    return null;
  }
}
