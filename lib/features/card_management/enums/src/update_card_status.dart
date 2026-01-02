enum UpdateCardStatus {
  lostOrStolen,
  freeze,
  delete;

  String get title {
    switch (this) {
      case lostOrStolen:
        return 'Lost / Stolen';
      case freeze:
        return 'Freeze';
      case delete:
        return 'Delete';
    }
  }
}
