class WordModel {
  final String word;
  final List<String> meanings;

  WordModel({required this.word, 
  required this.meanings});

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      word: json['word'],
      meanings: (json['meanings'] as List).map((m) => m['definitions'][0]['definition'].toString()).toList(),
    );
  }
}
