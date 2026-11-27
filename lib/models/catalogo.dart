class Catalogo<T> {

  final List<T> _elementos = [];

  void agregar (T elemento){
    _elementos.add(elemento);
  }

  List<T> conseguirTodos(){

    return _elementos;
  }



}