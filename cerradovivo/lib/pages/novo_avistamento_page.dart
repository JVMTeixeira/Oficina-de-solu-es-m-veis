// novo_avistamento_page.dart
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/data/especies_data.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';
import 'package:cerradovivo/models/avistamento.dart';

class NovoAvistamentoPage extends StatefulWidget {
  const NovoAvistamentoPage({super.key});

  @override
  State<NovoAvistamentoPage> createState() => _NovoAvistamentoPageState();
}

class _NovoAvistamentoPageState extends State<NovoAvistamentoPage> {
    final _formKey = GlobalKey<FormState>();
    final _localController = TextEditingController();
    Especie? _especie;
    int _quantidade = 1;
    DateTime? _date = DateTime.now();
    TimeOfDay? _horario = TimeOfDay.now();

    @override
    void dispose() {
      _localController.dispose();
      super.dispose();
    }

    void _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1945),
      lastDate: DateTime.now(),
    );
    if (pickedDate == null || !mounted) return;
      setState(() => _date = pickedDate);
    }

    void _escolherHorario() async {
    final TimeOfDay? horario = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (horario == null || !mounted) return;
      setState(() => _horario = horario);
    }

    void salvar () {
        if(!_formKey.currentState!.validate()) return;

        context.read<AvistamentoProvider>().adicionar(
            Avistamento(
                local: _localController.text,
                especie: _especie!,
                quantidade: _quantidade,
                data: DateTime(
                  _date!.year,
                  _date!.month,
                  _date!.day,
                  _horario!.hour,
                  _horario!.minute,
                
                ),
            ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Avistamento registrado com sucesso!')),
        );
        Navigator.pop(context);
    }
        @override
        Widget build(BuildContext context) {
            return Scaffold(
                appBar: AppBar(title: const Text('Novo Avistamento')),
                body: Form(
                    key: _formKey,
                    child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                            DropdownButtonFormField<Especie>(
                                initialValue: _especie,
                                decoration: const InputDecoration(
                                    labelText: 'Espécie',
                                    border: OutlineInputBorder(),
                                ),
                                items: especiesCerrado
                                    .map((e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e.nome),
                                    ))
                                    .toList(),
                                onChanged: (value) => setState(() => _especie = value),
                                validator: (value) => value == null ? 'Selecione uma espécie' : null
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                                controller: _localController,
                                decoration: const InputDecoration(
                                    labelText: 'Local',
                                    hintText: "Ex.: Parque nacional da chapada dos veadeiros",
                                    border: OutlineInputBorder(),
                                ),
                                validator: (value) => value == null || value.trim().length < 3 ? 'Informe o local (mínimo 3 caracteres)' : null
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Text('Selecione a data: '),
                                ElevatedButton.icon(
                                    onPressed: _selectDate,
                                    icon: const Icon(Icons.date_range_outlined),
                                    label: Text('${_date!.day}/${_date!.month}/${_date!.year}'),
                                    iconAlignment: IconAlignment.end,
                                  )
                              ]
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text('Selecione o horario: '),
                                ElevatedButton.icon(
                                    onPressed: _escolherHorario,
                                    icon: const Icon(Icons.access_time),
                                    label: Text('${_horario!.hour}:${_horario!.minute}'),
                                    iconAlignment: IconAlignment.end,
                                  )
                              ]
                            ),
                            const SizedBox(height: 8),
                            Row(
                                children: [
                                    const Text('Quantidade'),
                                    IconButton(
                                        tooltip: 'Diminuir',
                                        onPressed: _quantidade > 1 ? () => setState(() => _quantidade--) : null,
                                        icon: const Icon(Icons.remove),
                                    ),
                                    Text('$_quantidade',
                                    style: Theme.of(context).textTheme.titleLarge),
                                    IconButton(
                                        tooltip: 'Aumentar',
                                        onPressed: () => setState(() => _quantidade++),
                                        icon: const Icon(Icons.add),
                                    ), 
                                ]
                            ),
                            const SizedBox(height: 16),
                            FilledButton.icon(
                                onPressed: salvar,
                                icon: const Icon(Icons.save),
                                label: const Text('Salvar'),
                            )
                        ]
                    )

                )
            );
    }
}

