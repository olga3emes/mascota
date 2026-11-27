import 'package:mascota/models/Par.dart';
import 'package:mascota/models/caja.dart';
import 'package:mascota/models/catalogo.dart';
import 'package:mascota/models/cliente.dart';
import 'package:mascota/models/mascota.dart';
import 'package:mascota/models/repository.dart';

void main(){

  var cajaNumero = Caja<int>(15);
  var cajaTexto = Caja<String>("Hello");

  print(cajaTexto.obtener().toString());

  var catalogo = Catalogo<String>();

  catalogo.agregar("Dario");
  catalogo.agregar("Criss");
  catalogo.agregar("Sergio");

  var catalogoMascotas = Catalogo<Mascota>();
  var hedwig=Mascota(6, "Hedwig", "Lechuza", 4, 6000.0, false, "Muríó en la última peli");
  catalogoMascotas.agregar(hedwig);

print(catalogo.conseguirTodos().toString());

var personajesMascotas= Par<String, String>("Harry", "Hedwig");

print("${personajesMascotas.clave} - ${personajesMascotas.valor}");

var mascotasRepository=Repository<Mascota>();
var clientesRepository=Repository<Cliente>();

final cliente1 = Cliente(1, 'Alejandro C.', 'ale@email.com', null, null);

mascotasRepository.items.add(hedwig);
clientesRepository.items.add(cliente1);

print(mascotasRepository.findById(6));
print(mascotasRepository.findByIdOrNull(1));
print(clientesRepository.findByIdOrNull(1));



}