import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

const cards = <Map <String,dynamic>> [
    {'elevation': 0.0, 'label': 'Pitrufquen'},
];



class HumidityScreen extends StatelessWidget {

  static const String name = 'humidity_screen';
  
  const HumidityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humidity Screen'),
      ),
      body:
      _CardsView(),

      floatingActionButton: FloatingActionButton(
      child: Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}

class _CardsView extends StatelessWidget {
  const _CardsView();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ...cards.map((card) => _CardType1(elevation: card['elevation'], label: card['label'])),
          ...cards.map((card) => _CardType2(elevation: card['elevation'], label: card['label'])),
          ...cards.map((card) => _CardType3(elevation: card['elevation'], label: card['label'])),
          ...cards.map((card) => CardType4(elevation: card['elevation'], label: card['label'])),
          const SizedBox(height: 110),
        ],
      ),
    );
  }
}



class _CardType1 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CardType1({
    required this.label,
    required this.elevation

  });

  @override
  Widget build(BuildContext context) {
    //final colors = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () {},
        child: Card(     
          elevation: elevation,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),         
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  
                  child: IconButton(
                    icon: const Icon(Icons.more_vert_outlined),
                    onPressed:(){},
                  ),
                  
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(label),
                )
              ],
            ),
          )
      ),
    );
  }
}

class _CardType2 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CardType2({
    required this.label,
    required this.elevation

  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        side: BorderSide(
          color: colors.outline
        )
      ),
      elevation: elevation,
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.more_vert_outlined),
                  onPressed:(){},
                ),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(label),
              )
            ],
          ),
        ),
      )
    );
  }
}

class _CardType3 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CardType3({
    required this.label,
    required this.elevation

  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        side: BorderSide(
          color: colors.outline

        )
      ),
      elevation: elevation,
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.more_vert_outlined),
                  onPressed:(){},
                ),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(label),
              )
            ],
          ),
        ),
      )
    );
  }
}

/*
class _CardType4 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CardType4({
    required this.label,
    required this.elevation

  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        side: BorderSide(
          color: colors.outline

        )
      ),
      
      elevation: elevation,
      child: InkWell(
        onTap: () {},
        child: SizedBox(
          width: double.infinity,
          height: 80,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
            child: Column(
              children: [
                /*
                Align(
                  alignment: Alignment.topRight,
                  
                  child: IconButton(
                    icon: const Icon(Icons.more_vert_outlined),
                    onPressed:(){},
                  ),
                  
                ),
                */
                Align(
                  alignment: Alignment.centerLeft, // izquierda + centrado vertical
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, // negrita
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}
*/

class CardType4 extends StatelessWidget {

  final String label;
  final double elevation;

  const CardType4({
    super.key, 
    required this.label,
    required this.elevation

  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        side: BorderSide(
          color: colors.outline

        )
      ),
      
      elevation: elevation,
      child: InkWell(
        onTap: () {},
        child: SizedBox(
          width: double.infinity,
          height: 100,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      )
    );
  }
}

