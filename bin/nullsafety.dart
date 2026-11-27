void main() {
  String? telefono = "";

  telefono = null;

  print(telefono);

  List<String?>? vacunas = ["Rabia", "Antiparásitos", "Antiácaros", null];

  print(vacunas[0]?.length);
}
