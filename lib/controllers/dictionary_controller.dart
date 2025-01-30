import 'package:dictionary/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class DictionaryController extends ChangeNotifier {
  final DictionaryService _service = DictionaryService();
  final FlutterTts _tts = FlutterTts();

  List<Map<String, dynamic>> history = [];
  List<String> favorites = [];
  Map<String, dynamic>? currentWord;
  bool isLoading = false; // Track loading state

  // Search for a word
  Future<void> searchWord(String word) async {
    isLoading = true; // Set loading to true before starting the search
    notifyListeners(); // Notify listeners to update the UI

    currentWord = await _service.fetchWord(word);

    if (currentWord != null && !history.any((w) => w['word'] == word)) {
      history.insert(0, currentWord!); // Add the new word to history
    }

    isLoading = false; // Set loading to false after the search is done
    notifyListeners(); // Notify listeners to update the UI
  }

  // Toggle favorite status of a word
  void toggleFavorite(String word) {
    favorites.contains(word) ? favorites.remove(word) : favorites.add(word);
    notifyListeners();
  }

  // Speak the word using Text-to-Speech
  Future<void> speakWord(String word) async {
    await _tts.speak(word);
  }
}
