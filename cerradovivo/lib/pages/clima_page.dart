import 'package:cerradovivo/services/clima_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/models/clima.dart';

class ClimaPage extends StatefulWidget {
  const ClimaPage({super.key});

  @override
  State<ClimaPage> createState() => _ClimaPageState();
}

class _ClimaPageState extends State<ClimaPage> {
  final _service = ClimaService();
  late Future<Clima> _future;
  
  @override
  void initState() {
    super.initState();
    _future = _service.buscar();
  }

  void recarregar() => setState(() {
    _future = _service.buscar();
  });

  //Faixasde referencia - Defesa Civil - Período Seco
  (String, Color) _alerta(int u){
    if (u < 12) return ('Emergencia : umidade crítica', Colors.red);
    if (u < 20) return ('Alerta : evite atividades físicas', Colors.orange);
    if (u < 30) return ('Atenção : hidrate-se', Colors.yellow);
    return ('Umidade adequada', Colors.green);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima no Cerrado'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: recarregar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<Clima>(
        future: _future,
        builder: (context, snap){
          // 1 - carregando
          if (snap.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator());
          }
          //2 - erro
          if (snap.hasError){
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size:48),
                  const SizedBox(height: 8),
                  const Text('Não foi possível carregar os dados'),
                  TextButton(
                    onPressed: recarregar,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }
          //3 - sucesso
          final c = snap.data!;
          final (mensagem, cor) = _alerta(c.umidade);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.water_drop, size: 64, color:cor),
                Text(
                  '${c.umidade}%',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  'Umidade relativa - ${c.temperatura.toStringAsFixed(1)}°C',
                ),
                const SizedBox(height: 16),
                Chip(
                  label: Text(mensagem),
                  backgroundColor: cor.withValues(alpha: 0.15),
                ),
                const SizedBox(height: 8),
                const Text(
                  'local: Brasília-DF'
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}