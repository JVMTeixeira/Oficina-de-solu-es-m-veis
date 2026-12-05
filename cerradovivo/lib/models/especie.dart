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

  String get statusDescricao {
    switch (status) {
      case 'EW' => 'Extinta na Natureza',
      case 'EX' => 'Extinta',
      case 'CR' => 'Criticamente em Perigo',
      case 'EN' => 'Em Perigo',
      case 'VU' => 'Vulnerável',
      case 'NT' => 'Quase Ameaçada',
      case 'LC' => 'Pouco Preocupante',
      default => 'Não Avaliada',
    }
  }

}