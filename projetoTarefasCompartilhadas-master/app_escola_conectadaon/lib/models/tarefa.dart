import 'usuario.dart';

class Tarefa {

  final int? id;

  final String titulo;
  final String descricao;

  final String? resposta;
  final String status;

  final Usuario? criador;
  final Usuario? destinatario;

  Tarefa({
    this.id,
    required this.titulo,
    required this.descricao,
    this.resposta,
    required this.status,
    this.criador,
    this.destinatario,
  });

  factory Tarefa.fromJson(Map<String, dynamic> json) {

    return Tarefa(
      id: json['id'],

      titulo: json['titulo'] ?? '',

      descricao: json['descricao'] ?? '',

      resposta: json['resposta'],

      status: json['status'] ?? '',

      criador: json['criador'] != null
          ? Usuario.fromJson(json['criador'])
          : null,

      destinatario: json['destinatario'] != null
          ? Usuario.fromJson(json['destinatario'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'id': id,

      'titulo': titulo,

      'descricao': descricao,

      'resposta': resposta,

      'status': status,

      'criador': criador?.toJson(),

      'destinatario': destinatario?.toJson(),
    };
  }
}