import 'package:mascota/models/mascota.dart';

Iterable<int>numeros() sync*{
  yield 1;
  yield 2;
  yield 3;
  yield 4;
}
Iterable<String>animalitos() sync*{
  yield 'Perro';
  yield 'Gato';
  yield 'Pez';
  yield 'Ave';
}


Iterable<Mascota>generarCatalogo(List<Mascota>mascotas)sync*{
  for (final mascota in mascotas){
    yield mascota;
  }
}

Iterable<String>mascotaPrecios(List<Mascota>mascotas)sync*{
yield* generarCatalogo(mascotas).map((m)=>"${m.nombre} - ${m.precio}");
}

Stream<String> eventos() async*{
  yield 'Inicio';

  await Future.delayed(Duration(seconds: 2));

  yield 'Fin';
}

Iterable<int>todos() sync*{
  yield 0;
  yield* numeros();
  yield 5;
}

Stream<String> ventas() async* {
  yield 'Venta de Toby';

  await Future.delayed(
    Duration(seconds: 2),
  );

  yield 'Venta de Luna';

  await Future.delayed(
    Duration(seconds: 2),
  );

  yield 'Venta de Nemo';
}


void main() async{

// for (final n in numeros()){
//   print(n);
// }

// for (final ani in animalitos()){
//   print(ani);
// }

// List<Mascota> catalogo = [
//     Mascota(1, 'Toby', 'Perro', 2, 500, true,null),
//     Mascota(2, 'Luna', 'Gato', 1, 300, true,null),
//     Mascota(3, 'Nemo', 'Pez', 3, 25, true,null),
//   ];

// print(generarCatalogo(catalogo));

// print(todos());

// print(mascotaPrecios(catalogo));

await for(final evento in eventos()){
print(evento);
}

await for (
  final venta in ventas()
) {
  print(venta);
}



}