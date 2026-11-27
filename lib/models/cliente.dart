import 'package:mascota/models/entidad.dart';

class Cliente extends Entidad {


String nombre;
String email;
String? telefono;
String? direccion;

Cliente(
  super.id, this.nombre, this.email, this.telefono, this.direccion
);

@override
  String toString() {
    return '$nombre($email) -${telefono ?? "Sin teléfono"}';
   
  }

  void mostrar(){
    var tlfn= (telefono ?? "Sin teléfono");
    print('$nombre($email) -$tlfn!');
  }

}