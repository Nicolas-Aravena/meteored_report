import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {

  static const String name = 'settings_screen';
  
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Screen'),
        actions: []
      ),
      body: ButtonsSettings(),
      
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

class ButtonsSettings extends StatelessWidget {
  const ButtonsSettings({super.key});

  @override
  Widget build(BuildContext context) {

    //bool isDark = true;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Column(
          spacing: 10,
          //alignment: WrapAlignment.center,
          children: [

            FilledButton.icon(
              onPressed: (){
                showAboutDialog(
                  context: context, 
                  children: [
                    const Text('Licencias ocupadas en la aplicacion')
                    ]
              );
                
              },
              icon: Icon(Icons.circle_rounded),
              label: const Text('Pitrufquen'),
              ),

            ElevatedButton.icon(
              onPressed: (){},
              icon: Icon(Icons.circle_outlined),
              label: const Text('Santiago'),
              ),

            const _CustomButton(),

            SizedBox(
              
              child: StatusChip(            
                label: "Pending",
                color: Color(0xFFF4A261),
                icon: Icons.warning_amber_rounded,
                onPressed: () {}
                ),
            ),
            StatusChip(
              label: "In progress",
              color: Color(0xFF4A90E2),
              icon: Icons.autorenew,
              onPressed: () {}
              ),
              SizedBox(
              child: StatusChip(
                label: "Tema",
                color: Color(0xFF6C63FF),
                icon: Icons.color_lens,
                onPressed: () {
                  context.push('/theme_changer_screen');
                }
               ),
            ),

            StatusChip(
              label: "Submitted",
              color: Color(0xFF6C63FF),
              icon: Icons.send,
              onPressed: () {}
              ),
            
            StatusChip(
              label: "Licencias",
              color: Color(0xFFF4B860),
              icon: Icons.rate_review,
              onPressed: () {
                  showAboutDialog(
                    context: context, 
                    children: [
                      const Text('Licencias ocupadas en la aplicacion')
                      ]
                );
              }
              ),
            StatusChip(
              label: "Success",
              color: Color(0xFF4CAF50),
              icon: Icons.check_circle,
              onPressed: () {}
              ),
            StatusChip(
              label: "Failed",
              color: Color(0xFFE76F51),
              icon: Icons.cancel,
              onPressed: () {}
             ),
            SizedBox(
              child: StatusChip(
                label: "Expired",
                color: Colors.grey,
                icon: Icons.access_time,
                onPressed: () {}
               ),
            ),


/*
            SwitchListTile(
              title: const Text('Modo oscuro'),
              subtitle: const Text('controles adicionales'),
              value:  isDark, 
              onChanged: (value) => setState((){
                isDark = ! isDark;
              }))
*/

          ],
        ),
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  const _CustomButton();

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: () {
                showAboutDialog(
                  context: context, 
                  children: [
                    const Text('Licencias ocupadas en la aplicacion')
                    ]
                  );               
                },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            child: Row(
              mainAxisSize: MainAxisSize.min, // importante
              children: [
                //Icon(Icons.circle_rounded, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  'Licencia',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onPressed; 

  const StatusChip({
    super.key,
    required this.label,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material( 
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed, //
        borderRadius: BorderRadius.circular(30),
        child: Container(
          width: 200,
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

*/

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onPressed; 

  const StatusChip({
    super.key,
    required this.label,
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material( 
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          width: 200,
          height: 55,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Stack(
            children: [

              // 🔹 ICONO (posición fija en px desde la izquierda)
              Positioned(
                left: 43, // control exacto en píxeles
                top: 0,
                bottom: 0,
                child: Center(
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
              ),

              // 🔹 TEXTO (centrado real del botón)
            // 🔹 TEXTO (posición exacta también)
              Positioned(
                left: 75, //  aquí mandas tú (px)
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}