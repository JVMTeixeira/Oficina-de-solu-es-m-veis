// especie.dart

enum TipoEspecie { fauna, flora }

class Especie {
  final String nome;
  final String nomeCientifico;
  final TipoEspecie tipo;
  final String status; // IUCN status
  final String descricao;

  const Especie({
    required this.nome,
    required this.nomeCientifico,
    required this.tipo,
    required this.status,
    required this.descricao,
  });

  bool get ameacada => const ['CR', 'EN', 'VU'].contains(status);

  String get statusDescricao => switch (status) {
      'EW' => 'Extinta na Natureza',
      'EX' => 'Extinta',
      'CR' => 'Criticamente em Perigo',
      'EN' => 'Em Perigo',
      'VU' => 'Vulnerável',
      'NT' => 'Quase Ameaçada',
      'LC' => 'Pouco Preocupante',
      _ => 'Não Avaliada',
  };
}