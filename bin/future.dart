import 'package:mascota/repositories/mascota_repository.dart';

// Future<String>obtenerMensaje() async{
//  await Future.delayed(Duration(seconds: 2));
// return "hola mundo";
// }



 void main()async{

//  print(await obtenerMensaje());
 
//await MascotaRepository.insertarMascota(Mascota m);

//await MascotaRepository.actualizarPrecio(550, 14);

await MascotaRepository.eliminarMascota(13);

print(await MascotaRepository.obtenerListadoMascota(20));


  
}