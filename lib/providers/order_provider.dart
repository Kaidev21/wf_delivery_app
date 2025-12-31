import 'package:flutter/foundation.dart';
import '../models/order.dart';

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [
    // Sample data
    Order(
      id: '001',
      productName: 'Smartphone Samsung Galaxy',
      quantity: 1,
      clientName: 'Jean-Claude',
      clientPhone: '+237 6 70 00 00 01',
      clientCity: 'Douala',
      status: OrderStatus.pending,
    ),
    Order(
      id: '002',
      productName: 'Ordinateur Portable HP',
      quantity: 1,
      clientName: 'Marie Kamga',
      clientPhone: '+237 6 70 00 00 02',
      clientCity: 'Yaoundé',
      status: OrderStatus.pending,
    ),
    Order(
      id: '003',
      productName: 'Écouteurs Bluetooth',
      quantity: 2,
      clientName: 'Paul Nguema',
      clientPhone: '+237 6 70 00 00 03',
      clientCity: 'Bafoussam',
      status: OrderStatus.accepted,
      departureTime: '08:00',
      arrivalTime: '14:00',
      destinationCity: 'Bafoussam',
      shippingAgency: 'Touristique Express',
    ),
    Order(
      id: '004',
      productName: 'Tablette iPad',
      quantity: 1,
      clientName: 'Sophie Mballa',
      clientPhone: '+237 6 70 00 00 04',
      clientCity: 'Douala',
      status: OrderStatus.inTransit,
      departureTime: '10:00',
      arrivalTime: '16:00',
      destinationCity: 'Douala',
      shippingAgency: 'General Express',
    ),
    Order(
      id: '005',
      productName: 'Montre Connectée',
      quantity: 1,
      clientName: 'Thomas Essono',
      clientPhone: '+237 6 70 00 00 05',
      clientCity: 'Yaoundé',
      status: OrderStatus.delivered,
      deliveryDate: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  List<Order> get pendingOrders =>
      _orders.where((order) => order.status == OrderStatus.pending).toList();

  List<Order> get acceptedOrders =>
      _orders.where((order) => order.status == OrderStatus.accepted).toList();

  List<Order> get inTransitOrders =>
      _orders.where((order) => order.status == OrderStatus.inTransit).toList();

  List<Order> get deliveredOrders =>
      _orders.where((order) => order.status == OrderStatus.delivered).toList();

  List<Order> get complainedOrders =>
      _orders.where((order) => order.status == OrderStatus.complained).toList();

  void acceptOrder(String orderId) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.status = OrderStatus.accepted;
    notifyListeners();
  }

  void setInTransit(String orderId, String departureTime, String arrivalTime,
      String destinationCity, String shippingAgency) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.status = OrderStatus.inTransit;
    order.departureTime = departureTime;
    order.arrivalTime = arrivalTime;
    order.destinationCity = destinationCity;
    order.shippingAgency = shippingAgency;
    notifyListeners();
  }

  void deliverOrder(String orderId) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.status = OrderStatus.delivered;
    order.deliveryDate = DateTime.now();
    notifyListeners();
  }

  void confirmDelivery(String orderId, double productRating, double appRating,
      String reviewComment) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.productRating = productRating;
    order.appRating = appRating;
    order.reviewComment = reviewComment;
    notifyListeners();
  }

  void fileComplaint(String orderId, String complaintReason) {
    final order = _orders.firstWhere((o) => o.id == orderId);
    order.status = OrderStatus.complained;
    order.complaintReason = complaintReason;
    order.complaintDate = DateTime.now();
    notifyListeners();
  }

  Order? getOrderById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }
}
