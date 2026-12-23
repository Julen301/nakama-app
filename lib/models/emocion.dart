import 'package:cloud_firestore/cloud_firestore.dart';

//lista de emociones que se pueden elegir
enum TipoEmocion {contento, tranquilo, triste, enfadado, asustado, cansado}

class Emocion {
  const Emocion({
    required this.id,
    required this.tipo,
    required this.fecha,
    required this.autorUid,
    this.nota,//es opcional
  });

  final String id;
  final TipoEmocion tipo;
  final DateTime fecha;
  final String autorUid;
  final String? nota;

  //convierte los datos en un objeto Emocion
  factory Emocion.fromMap(String id, Map<String, dynamic> map) => Emocion(
    id: id,
    tipo: TipoEmocion.values.byName(map['emocion'] as String),
    fecha: (map['fecha'] as Timestamp).toDate(),
    autorUid: map['autorUid'] as String? ?? '',
    nota: map['nota'] as String?,
  );

  //convierte el el objeto en un Map.
  Map<String, dynamic> toMap() => {
    'emocion': tipo.name,
    'fecha': Timestamp.fromDate(fecha),
    'autorUid': autorUid,
    'nota': nota,
  };
}