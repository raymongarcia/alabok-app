class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.shopId,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  final String shopId;
}

class Shop {
  const Shop({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.products,
  });

  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<Product> products;
}

class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
    required this.shopId,
    required this.shopName,
  });

  final Product product;
  final int quantity;
  final String shopId;
  final String shopName;
}
