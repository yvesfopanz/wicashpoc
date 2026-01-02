enum CardType {
  gold,
  premium,
  platinum,
  physicalCard;

  String get title {
    switch (this) {
      case gold:
        return 'Gold';
      case premium:
        return 'Premium';
      case platinum:
        return 'Platinum';
      case physicalCard:
        return 'Add an existing physical card';
    }
  }
}
