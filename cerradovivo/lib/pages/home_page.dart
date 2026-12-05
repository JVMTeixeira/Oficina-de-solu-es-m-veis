import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cerrado Vivo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [ 
                const SizedBox(height: 24),
                const Icon(Icons.park, size: 96, color: Color(0xFF6B8E23)),
                const SizedBox(height: 16),
                Text(
                  'Conheça o Cerrado e suas espécies!',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),
                Text(
                  'O Cerrado é um bioma brasileiro rico em biodiversidade, com uma variedade de espécies de plantas e animais. Explore o aplicativo para aprender mais sobre esse ecossistema único.',
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
            ]
          ),
        ),
      ),
    );
  }
}