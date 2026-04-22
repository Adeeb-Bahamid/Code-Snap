import 'package:flutter/material.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import '../constants/language_category.dart';
import '../constants/theme_code.dart';

class CardSnippet extends StatelessWidget {
  final Color colorLanguage;
  final Language language;
  final String image;
  const CardSnippet({
    super.key,
    required this.colorLanguage,
    required this.language,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme color = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'App Bar Fluter Project',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Image.asset(
                  image,
                  width: 20,
                  height: 20,
                ),
                const SizedBox(width: 5),
                Container(
                  margin: const EdgeInsets.only(top: 3, bottom: 5),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: color.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                      border:
                          Border.all(color: color.primary.withOpacity(0.3))),
                  child: Text(
                    language.value,
                    style: TextStyle(fontSize: 11, color: color.primary),
                  ),
                ),
              ],
            ),
            //Code Container
            Row(
              children: [
                Container(
                  height: 80,
                  width: 5,
                  decoration: BoxDecoration(
                    color: colorLanguage,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(5),
                        bottomLeft: Radius.circular(5)),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 80,
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: color.primary.withOpacity(0.1),
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(5),
                          bottomRight: Radius.circular(5)),
                    ),
                    child: SingleChildScrollView(
                      child: HighlightView(
                        '''#include <iostream>
using namespace std;

int main() {
    // الآن سيتم تلوين النصوص بشكل صحيح
    cout << "Hello World" << endl;
    return 0;
}''',
                        language: language.value,
                        theme: vsCodeDarkPlus,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: List.generate(3, (index) {
                return const Text('#tags');
              }),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.star,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.delete,
                    size: 20,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
