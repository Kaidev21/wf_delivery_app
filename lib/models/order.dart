enum OrderStatus {
  pending,
  accepted,
  inTransit,
  delivered,
  complained
}

class Order {
  final String id;
  final String productName;
  final int quantity;
  final String clientName;
  final String clientPhone;
  final String clientCity;
  OrderStatus status;
  
  // Transit information
  String? departureTime;
  String? arrivalTime;
  String? destinationCity;
  String? shippingAgency;
  
  // Delivery information
  DateTime? deliveryDate;
  
  // Rating information
  double? productRating;
  double? appRating;
  String? reviewComment;
  
  // Complaint information
  String? complaintReason;
  DateTime? complaintDate;

  Order({
    required this.id,
    required this.productName,
    required this.quantity,
    required this.clientName,
    required this.clientPhone,
    required this.clientCity,
    this.status = OrderStatus.pending,
    this.departureTime,
    this.arrivalTime,
    this.destinationCity,
    this.shippingAgency,
    this.deliveryDate,
    this.productRating,
    this.appRating,
    this.reviewComment,
    this.complaintReason,
    this.complaintDate,
  });

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'En attente';
      case OrderStatus.accepted:
        return 'Acceptée';
      case OrderStatus.inTransit:
        return 'En transit';
      case OrderStatus.delivered:
        return 'Livrée';
      case OrderStatus.complained:
        return 'Réclamation';
    }
  }
}
