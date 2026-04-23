class Gasto {
  final String id;
  final String titulo;
  final double monto;
  final String categoria;
  final DateTime fecha;

  Gasto({
    required this.id,
    required this.titulo,
    required this.monto,
    required this.categoria,
    required this.fecha,
  });
}