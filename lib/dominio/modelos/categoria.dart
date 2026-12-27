/// Categorías de la tienda. El `name` de cada valor es su id en Firestore.
enum Categoria {
  audifonos('Audífonos', 'Audífonos'),
  microfonos('Micrófonos', 'Micrófonos'),
  bocinas('Bocinas y monitores', 'Bocinas'),
  interfaces('Interfaces de audio', 'Interfaces'),
  gaming('Gaming', 'Gaming'),
  cables('Cables y accesorios', 'Cables');

  const Categoria(this.nombre, this.nombreCorto);

  final String nombre;
  final String nombreCorto;
}
