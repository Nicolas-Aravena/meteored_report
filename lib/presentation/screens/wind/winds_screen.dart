import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WindCard {
  final double elevation;
  final String label;

  WindCard({
    required this.elevation,
    required this.label,
  });
}

class WindsScreen extends StatelessWidget {

  static const String name = 'winds_screen';

  const WindsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final int cantidad = 20;

    final List<WindCard> cards = List.generate(
      cantidad,
      (index) => WindCard(
        elevation: 0.0,
        label: 'Datos ${index + 1}',
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wind Screen'),
      ),

      body: ListView.builder(
        itemCount: cards.length,
        itemBuilder: (context, index) {

          final card = cards[index];
          final colors = Theme.of(context).colorScheme;

          return Card(
            elevation: card.elevation,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            shape: RoundedRectangleBorder(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              side: BorderSide(
              color: colors.outline

            )
            ),
            
            /*
            child: ListTile(
              leading: const Icon(Icons.air),
              title: Text(
                card.label,
                style: const TextStyle(fontSize: 16),
              ),
              onTap: () {},
            ),
*/

            child: InkWell(
              onTap: () {},
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      const Icon(Icons.air, size: 30),
                      const SizedBox(width: 10),
                                        
                        Text(
                        card.label,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ]
                  ),
                ),
              ),
            )
          );
        },
      ),
      
      //drawer: const SideMenu(),
      
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}