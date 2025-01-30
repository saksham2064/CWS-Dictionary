// import 'package:dictionary/views/history_page.dart';
// import 'package:dictionary/views/home_page.dart';
// import 'package:flutter/material.dart';

// import 'favorites_page.dart';
// import 'settings_page.dart';

// class AppDrawer extends StatelessWidget {
//   const AppDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: BoxDecoration(color: Colors.blueAccent),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Icon(Icons.book, size: 50, color: Colors.white),
//                 SizedBox(height: 10),
//                 Text("Dictionary App", style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold)),
//               ],
//             ),
//           ),
//           ListTile(leading: Icon(Icons.home), title: Text('Home'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()))),
//           // ListTile(leading: Icon(Icons.history), title: Text('History'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen()))),
//           ListTile(leading: Icon(Icons.favorite), title: Text('Favorites'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => FavoriteManager()))),
//           ListTile(leading: Icon(Icons.settings), title: Text('Settings'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsPage()))),
//         ],
//       ),
//     );
//   }
// }
