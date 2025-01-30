
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/dictionary_controller.dart';
import 'word_details_screen.dart';
import 'favorites_page.dart';
import 'history_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> sampleWords = ["Apple", "Ball", "Cat", "Dog", "Eagle", "Fox", "Galaxy", "Horizon", "Innovation"];

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<DictionaryController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('CWS Dictionary', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: _buildDrawer(context),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(controller),
            SizedBox(height: 20),
            _buildSuggestionsSection(),
            SizedBox(height: 20),
            controller.isLoading
                ? CircularProgressIndicator()
                : Expanded(child: _buildHistoryList(controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(DictionaryController controller) {
    return TextField(
      controller: _searchController,
      decoration: InputDecoration(
        labelText: 'Search for a word...',
        labelStyle: TextStyle(color: Colors.deepPurple),
        border: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.deepPurple, width: 2)),
        suffixIcon: IconButton(
          icon: Icon(Icons.search, color: Colors.deepPurple),
          onPressed: () {
            controller.searchWord(_searchController.text);
          },
        ),
      ),
    );
  }

  // A section to show suggested words, this could be replaced with real suggestions in the future
  Widget _buildSuggestionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Suggested Words",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: sampleWords.map((word) {
            return GestureDetector(
              onTap: () {
                _searchController.text = word; // Fill the search bar with the tapped word
              },
              child: Chip(
                label: Text(word),
                backgroundColor: Colors.deepPurple.shade50,
                labelStyle: TextStyle(color: Colors.deepPurple),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // A list displaying the user's search history
  Widget _buildHistoryList(DictionaryController controller) {
    return controller.history.isEmpty
        ? Center(child: Text("No words found", style: TextStyle(color: Colors.deepPurple, fontSize: 18)))
        : ListView(
            children: controller.history.map((wordData) {
              return Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                elevation: 5,
                child: ListTile(
                  contentPadding: EdgeInsets.all(12),
                  title: Text(wordData['word'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                  subtitle: Text(wordData['meaning'], style: TextStyle(color: Colors.black54)),
                  trailing: IconButton(
                    icon: Icon(Icons.volume_up, color: Colors.deepPurple),
                    onPressed: () => controller.speakWord(wordData['word']),
                  ),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => WordDetailsScreen(wordData: wordData)));
                  },
                ),
              );
            }).toList(),
          );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      shadowColor: Colors.white,
      backgroundColor: Colors.deepPurple.shade50,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/logo.png', width: 50, height: 50),
                SizedBox(height: 8),
                Text('Dictionary App', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text("Our Dictionary, Your Knowledge.", style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.white70)),
              ],
            ),
          ),
          _buildDrawerItem(Icons.home, 'Home', () => Navigator.pop(context)),
          _buildDrawerItem(Icons.favorite, 'Favorites', () => Navigator.push(context, MaterialPageRoute(builder: (context) => FavoritesScreen()))),
          _buildDrawerItem(Icons.history, 'History', () => Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen()))),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title, style: TextStyle(color: Colors.deepPurple)),
      onTap: onTap,
    );
  }
}
