import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/constants/language_category.dart';
import '../../../core/widget/card_snippet.dart';
import 'widget/filter_chaips.dart';
import 'widget/search_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    ColorScheme color = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CodeSnap'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.sort))
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Center(child: Text('CodeSnap'))),
            InkWell(
              onTap: () async {
                GoogleSignIn googleSignIn = GoogleSignIn();
                await googleSignIn.signOut();
                await FirebaseAuth.instance.signOut();
              },
              child: const ListTile(
                leading: Icon(Icons.logout),
                title: Text('Logout'),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Search(),
            const SizedBox(height: 10),

            //>>>>>>>>>>>>>>>filter chaips<<<<<<<<<<<<<<
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  categories.length,
                  (index) {
                    return FilterChaips(
                      nameButton: categories[index].value,
                      isSelected: selectedIndex == index,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 10),
            //>>>>>>>>>>>>>>>>>>>>>>Card Snippets<<<<<<<<<<<<<<<<<<<<<<
            Expanded(
              child: ListView.builder(
                  itemCount: languageCategory.length,
                  itemBuilder: (context, index) {
                    return CardSnippet(
                      colorLanguage: languageCategory[index].color,
                      language: languageCategory[index].language,
                      image: languageCategory[index].image,
                    );
                  }),
            )
          ],
        ),
      ),

      //>>>>>>>>>>>>>>>>>>>>>> Floating Action Button <<<<<<<<<<<<<<<<<<<<<<<<<<
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.transparent,
        onPressed: () {},
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: LinearGradient(colors: [
                // Colors.purple,
                color.tertiary,
                color.primary,
              ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
          child: Icon(
            Icons.add,
            color: color.surface,
          ),
        ),
      ),

      //>>>>>>>>>>>>>>>>> Bottom Navigation Bar <<<<<<<<<<<<<<<<<<<<<<<<<<<<
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value) {
            setState(() {
              _currentIndex = value;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.explore), label: 'Explore'),
            BottomNavigationBarItem(
                icon: Icon(Icons.favorite), label: 'Favorite'),
          ]),
    );
  }
}
