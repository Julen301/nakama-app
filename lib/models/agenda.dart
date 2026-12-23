import 'pictograma.dart';

//esta clase representa una actividad dentro de agenda
class PasoAgenda{
  const PasoAgenda({
    required this.id,
    required this.pictograma,
    required this.hora,
    this.hecho = false,//empieza sin completar por defecto
  });

  final String id;
  final Pictograma pictograma;
  final String hora;
  final bool hecho;

  //recupera los datos guardados en map convirtiendolos en un objeto
  factory PasoAgenda.fromMap(Map<String, dynamic> map) => PasoAgenda(
    id: map['id'] as String,
    pictograma: Pictograma.fromMap(Map<String, dynamic>.from(map['pictograma'] as Map)),
    hora: map['hora'] as String? ?? '00:00',
    hecho: map['hecho'] as bool? ?? false,
  );

  //convierte el objeto en map y guarda los datos
  Map<String, dynamic> toMap() => {
    'id': id,
    'pictograma': pictograma.toMap(),
    'hora': hora,
    'hecho': hecho,
  };

  /*
    crea una copia del paso asi permite modificar algunos datos
    permite cambiar el estado y la hora.
   */
  PasoAgenda copyWith({bool? hecho, String? hora}) => PasoAgenda(
      id: id,
      pictograma: pictograma,
      hora: hora ?? this.hora,
      hecho: hecho?? this.hecho,
  );
}

//esta clase representa la agenda de un dia en concreto
class Agenda {

  //recibe la fecha y la lista de pasos de ese dia.
  const Agenda({
    required this.fecha,
    required this.pasos,
});
  final String fecha;
  final List<PasoAgenda> pasos;

  //convierte los datos de un map en un objeto agenda
  factory Agenda.fromMap(String fecha, Map<String, dynamic> map) => Agenda(
    fecha: fecha,

    /*
      recupera la lista de pasos, si no existe crea una vacia
      y convierte cada map en un objeto PasoAgenda
     */
    pasos: (map['pasos'] as List<dynamic>? ?? []).map((p) =>
    PasoAgenda.fromMap (Map<String, dynamic>.from(p as Map))).toList(),
  );

  //convierte la agenda en un map para poder guardarlo
  Map<String, dynamic> toMap() => {
    'fecha': fecha,
    'pasos': pasos.map((p) => p.toMap()).toList(),
  };
}