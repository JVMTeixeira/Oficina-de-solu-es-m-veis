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
  final Map<String,(double,double)> _localizacoes = {
    "Brasília-DF" : (-15.78,-47.93),
    "Goiânia-GO" : (-16.6864,-49.2643),
    "Cuiabá-MT" : (-15.6010,-56.0974),
    "Palmas-TO" : (-10.2400,-48.3558),
    "Campo Grande-MS" : (-20.4486,-54.6295),
  };
  String _local = "Brasília-DF";
  
  @override
  void initState() {
    super.initState();
    _future = _service.buscar(latitude : _localizacoes[_local]!.$1,longitude: _localizacoes[_local]!.$2);
  }

  void recarregar() => setState(() {
    _future = _service.buscar(latitude : _localizacoes[_local]!.$1,longitude: _localizacoes[_local]!.$2);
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
          DropdownButton<String>(
            icon: const Icon(Icons.keyboard_arrow_down),
            value: _local,
            items: _localizacoes.keys.map((String cidade) {
              return DropdownMenuItem<String>(
                value: cidade,
                child: Text(cidade),
              );
            }).toList(),
            onChanged: (String? novaCidade) {
              if (novaCidade != null && novaCidade != _local) {
                setState(() {
                  _local = novaCidade;
                  recarregar();
                });
              }
            },
          ),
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
                Text(
                  'local: $_local'
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}