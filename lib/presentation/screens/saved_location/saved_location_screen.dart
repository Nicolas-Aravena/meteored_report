import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SavedLocationScreen extends StatelessWidget {

  static const String name = 'saved_location_screen';
  
  const SavedLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Screen'),
      ),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
      child: const Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: (){
        context.pop();
        }
      ),
    );
  }
}

      
            //TODO: agregar logica de botonnes donde al apretar un boton muestre el 
            //nombre de la ciudad y al seleccionarlo se cambie a esa informacion se actualise el home y te mande a lahome
            // el boton de la hubicacion ocupa en ese momento tendra un color verde

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [

            FilledButton.icon(
              onPressed: (){},
              icon: Icon(Icons.circle_rounded),
              label: const Text('Pitrufquen'),
              ),

            ElevatedButton.icon(
              onPressed: (){},
              icon: Icon(Icons.circle_outlined),
              label: const Text('Santiago'),
              ),

            const CustomButton(),


          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});
  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color:colors.primary,
        //color:Colors.grey,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
            child: Text('Mawidanshe', style:TextStyle(color: Colors.white))
            ),
        ),
      ),
    );
  }
}