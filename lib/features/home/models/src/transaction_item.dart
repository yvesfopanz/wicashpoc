class TransactionItem {
  final String iconUrl;
  final String title;
  final String date;
  final double price;
  final bool isPaymentIn;

  TransactionItem({
    required this.iconUrl,
    required this.title,
    required this.date,
    required this.price,
    required this.isPaymentIn,
  });
}
