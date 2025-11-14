// ignore_for_file: avoid_print
/// Clase que representa un producto individual.
class Product {
  String name;
  double price;
  Product({required this.name, required this.price});
}

class ShoppingCart {
  final List<Product> _items = [];
  final double taxRate = 0.15;
  double discountRate = 0.0;

  void addProduct(Product product) => _items.add(product);

  void applyDiscount(double rate) {
    if (rate >= 0.0 && rate <= 1.0) {
      discountRate = rate;
    }
  }

  double calculateSubtotal() {
    return _items.fold(0.0, (sum, item) => sum + item.price);
  }

  double calculateSubtotalAfterDiscount() {
    final subtotal = calculateSubtotal();
    return subtotal * (1.0 - discountRate);
  }

  double calculateTotal() {
    final subtotalNeto = calculateSubtotalAfterDiscount();
    return subtotalNeto * (1.0 + taxRate);
  }
}

void demoPunto6() {
  final cart = ShoppingCart();

  cart.addProduct(Product(name: "Monitor 4K", price: 450.00));
  cart.addProduct(Product(name: "Webcam HD", price: 55.50));

  cart.applyDiscount(0.10);

  final subtotal = cart.calculateSubtotal();
  final subtotalNeto = cart.calculateSubtotalAfterDiscount();
  final total = cart.calculateTotal();

  print("--- Resumen Rápido ---");
  print("Subtotal (antes de desc.): \$${subtotal.toStringAsFixed(2)}");
  print("Descuento (${(cart.discountRate * 100).toStringAsFixed(0)}%):  -\$${(subtotal - subtotalNeto).toStringAsFixed(2)}");
  print("Subtotal Neto:            \$${subtotalNeto.toStringAsFixed(2)}");
  print("Impuesto (${(ShoppingCart().taxRate * 100).toStringAsFixed(0)}%):        +\$${(total - subtotalNeto).toStringAsFixed(2)}");
  print("Total a Pagar:            \$${total.toStringAsFixed(2)}");
}

void main(List<String> args) {
  demoPunto6();
}
