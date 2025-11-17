class Databox<T> {
  final List<T> _items = [];

  void add(T item) {
    _items.add(item);
  }

  void clear() {
    _items.clear();
  }

  List<T> get items => List.unmodifiable(_items);
}
