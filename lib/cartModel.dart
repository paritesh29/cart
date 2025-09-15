class CartItem {
   int quantity;
  final int id;
  final String title;
  final String thumbnail;
  final double price;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    this.quantity = 1,
  });
}
