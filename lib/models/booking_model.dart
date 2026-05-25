class BookingModel {
  final int? id;
  final int clientId;
  final int serviceId;
  final String bookingDate;
  final String bookingTime;
  final String status;

  BookingModel({
    this.id,
    required this.clientId,
    required this.serviceId,
    required this.bookingDate,
    required this.bookingTime,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'service_id': serviceId,
      'booking_date': bookingDate,
      'booking_time': bookingTime,
      'status': status,
    };
  }
}