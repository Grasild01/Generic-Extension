extension ListFilterExtention<T> on List<T> {
  List<T> filterByQuery(String query) {
    if (query.isEmpty) return this;

    final lowerQuery = query.toLowerCase();

    return where(
      (item) => item.toString().toLowerCase().contains(lowerQuery),
    ).toList();
  }
}
