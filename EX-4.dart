enum OrderMethod {
  delivered(1.50),
  pickedUp(0);

  final double fee;
  const OrderMethod(this.fee);
}

class Products {
  final String _productName;
  double _productPrice;
  final String? _productDescription;

  String get productName => _productName;
  double get productPrice => _productPrice;
  String? get productDescription => _productDescription;

  Products(this._productName, this._productPrice, this._productDescription);

  @override
  String toString() {
    return 'Product: $_productName, Price: $_productPrice, Description: ${_productDescription ?? "N/A"}';
  }
}

class Address {
  final String _street;
  final String _city;
  final String _zipCode;

  String get street => _street;
  String get city => _city;
  String get zipCode => _zipCode;

  Address(this._street, this._city, this._zipCode);

  @override
  String toString() {
    return 'Address: $_street, $_city, $_zipCode';
  }
}

class Store {
  final String _storeName;
  final List<Products> _products = [];
  Address address;

  String get storeName => _storeName;
  List<Products> get products => _products;

  Store(this._storeName, this.address);

  Products createProduct(
      String productName, double productPrice, String productDescription) {
    Products newProduct =
        Products(productName, productPrice, productDescription);
    _products.add(newProduct);
    return newProduct;
  }

  @override
  String toString() {
    return 'Store: $_storeName, ${address.toString()}, Products: ${_products.map((p) => p.productName).join(", ")}';
  }
}

class Order {
  static int _nextId = 1;
  final int _orderId;
  final List<Products> _orderProducts = [];

  int get orderId => _orderId;
  List<Products> get orderProducts => _orderProducts;

  Order() : _orderId = _nextId++;

  double totalAmount(OrderMethod method) {
    double amount = _orderProducts.fold(0, (sum, p) => sum + p.productPrice);
    return amount + method.fee;
  }

  @override
  String toString() {
    return 'Order ID: $_orderId, Products: ${_orderProducts.map((p) => p.productName).join(", ")}';
  }
}

class Customer {
  String customerName;
  List<Order> orders = [];
  Address address;

  Customer(this.customerName, this.address);

  Order makeOrder(Store store, List<Products> products) {
    Order newOrder = Order();
    for (var product in products) {
      if (store.products.any((p) => p.productName == product.productName)) {
        newOrder.orderProducts.add(product);
      } else {
        print("Product ${product.productName} not in store ${store.storeName}");
      }
    }
    orders.add(newOrder);
    return newOrder;
  }

  @override
  String toString() {
    return 'Customer: $customerName, ${address.toString()} ';
  }
}

void main() {
  Address storeAddress = Address("123 Main St", "PP", "12345");
  Address customerAddress = Address("321 Side St", "PP", "54321");

  Store store = Store("Aurea", storeAddress);
  var p1 = store.createProduct("Orange", 12, "Fruit");
  var p2 = store.createProduct("Apple", 3, "Fruit");

  print(store.toString());

  Customer customer = Customer("Heng", customerAddress);

  Order order1 = customer.makeOrder(store, [p1, p2]);
  print(order1.toString());
  print(order1.totalAmount(OrderMethod.delivered));

  Products invalidProduct = Products("Banana", 5, "Fruit");
  Order order2 = customer.makeOrder(store, [invalidProduct]);

  print(order2.totalAmount(OrderMethod.pickedUp));
}
