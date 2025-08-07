import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';

class OrderService {
  static const String baseUrl = 'https://api.iway.com';
  static const String apiVersion = '/v1';

  Future<List<Order>> getAllOrders() async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));

      // Return mock orders
      return [
        Order(
          id: 'order_001',
          customerId: 'user_123',
          deliveryPartnerId: 'partner_001',
          pickupAddress: Address(
            id: 'addr_001',
            address: '123 Main St',
            city: 'New York',
            state: 'NY',
            pincode: '10001',
            latitude: 40.7128,
            longitude: -74.0060,
          ),
          deliveryAddress: Address(
            id: 'addr_002',
            address: '456 Broadway',
            city: 'New York',
            state: 'NY',
            pincode: '10002',
            latitude: 40.7589,
            longitude: -73.9851,
          ),
          customerName: 'John Doe',
          customerPhone: '+1234567890',
          customerEmail: 'john@example.com',
          amount: 25.0,
          finalAmount: 22.5,
          discountAmount: 2.5,
          coinsUsed: 10,
          scheduledPickupTime: DateTime.now().add(const Duration(hours: 1)),
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          status: OrderStatus.accepted,
          paymentStatus: PaymentStatus.completed,
        ),
        Order(
          id: 'order_002',
          customerId: 'user_123',
          pickupAddress: Address(
            id: 'addr_003',
            address: '789 5th Ave',
            city: 'New York',
            state: 'NY',
            pincode: '10003',
            latitude: 40.7505,
            longitude: -73.9934,
          ),
          deliveryAddress: Address(
            id: 'addr_004',
            address: '321 Park Ave',
            city: 'New York',
            state: 'NY',
            pincode: '10004',
            latitude: 40.7484,
            longitude: -73.9857,
          ),
          customerName: 'John Doe',
          customerPhone: '+1234567890',
          customerEmail: 'john@example.com',
          amount: 30.0,
          finalAmount: 30.0,
          scheduledPickupTime: DateTime.now().add(const Duration(hours: 3)),
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          status: OrderStatus.pending,
          paymentStatus: PaymentStatus.pending,
        ),
      ];
    } catch (e) {
      throw Exception('Failed to fetch orders: $e');
    }
  }

  Future<List<Order>> getOrdersForUser(String userId) async {
    try {
      final allOrders = await getAllOrders();
      return allOrders.where((order) => order.customerId == userId).toList();
    } catch (e) {
      throw Exception('Failed to fetch user orders: $e');
    }
  }

  Future<List<Order>> getOrdersForDeliveryPartner(String partnerId) async {
    try {
      final allOrders = await getAllOrders();
      return allOrders.where((order) => order.deliveryPartnerId == partnerId).toList();
    } catch (e) {
      throw Exception('Failed to fetch partner orders: $e');
    }
  }

  Future<Order?> createOrder({
    required String customerId,
    required Address pickupAddress,
    required Address deliveryAddress,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required double amount,
    double? discountAmount,
    int coinsUsed = 0,
    required double finalAmount,
    required DateTime scheduledPickupTime,
    String? notes,
    bool isRecurring = false,
    String? recurringSchedule,
  }) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 2));

      final order = Order(
        id: 'order_${DateTime.now().millisecondsSinceEpoch}',
        customerId: customerId,
        pickupAddress: pickupAddress,
        deliveryAddress: deliveryAddress,
        customerName: customerName,
        customerPhone: customerPhone,
        customerEmail: customerEmail,
        amount: amount,
        discountAmount: discountAmount,
        coinsUsed: coinsUsed,
        finalAmount: finalAmount,
        scheduledPickupTime: scheduledPickupTime,
        notes: notes,
        isRecurring: isRecurring,
        recurringSchedule: recurringSchedule,
        createdAt: DateTime.now(),
        status: OrderStatus.pending,
        paymentStatus: PaymentStatus.pending,
      );

      return order;
    } catch (e) {
      throw Exception('Failed to create order: $e');
    }
  }

  Future<bool> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      // In real app, this would update the order status on the server
      print('Order $orderId status updated to: $status');
      
      return true;
    } catch (e) {
      throw Exception('Failed to update order status: $e');
    }
  }

  Future<bool> acceptOrder(String orderId, String deliveryPartnerId) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      print('Order $orderId accepted by partner $deliveryPartnerId');
      
      return true;
    } catch (e) {
      throw Exception('Failed to accept order: $e');
    }
  }

  Future<bool> uploadPickupImage(String orderId, String imagePath) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 2));
      
      print('Pickup image uploaded for order $orderId: $imagePath');
      
      return true;
    } catch (e) {
      throw Exception('Failed to upload pickup image: $e');
    }
  }

  Future<bool> uploadDeliveryImage(String orderId, String imagePath) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 2));
      
      print('Delivery image uploaded for order $orderId: $imagePath');
      
      return true;
    } catch (e) {
      throw Exception('Failed to upload delivery image: $e');
    }
  }

  Future<bool> rateOrder(String orderId, double rating, String review) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      print('Order $orderId rated: $rating stars - $review');
      
      return true;
    } catch (e) {
      throw Exception('Failed to rate order: $e');
    }
  }

  Future<Order?> getOrderById(String orderId) async {
    try {
      final allOrders = await getAllOrders();
      return allOrders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      throw Exception('Failed to fetch order: $e');
    }
  }

  Future<List<Order>> getOrdersByStatus(OrderStatus status) async {
    try {
      final allOrders = await getAllOrders();
      return allOrders.where((order) => order.status == status).toList();
    } catch (e) {
      throw Exception('Failed to fetch orders by status: $e');
    }
  }

  Future<bool> cancelOrder(String orderId) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      print('Order $orderId cancelled');
      
      return true;
    } catch (e) {
      throw Exception('Failed to cancel order: $e');
    }
  }

  Future<Map<String, dynamic>> getOrderTracking(String orderId) async {
    try {
      // Mock API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Return mock tracking data
      return {
        'orderId': orderId,
        'status': 'in_transit',
        'estimatedDelivery': DateTime.now().add(const Duration(minutes: 30)),
        'currentLocation': {
          'latitude': 40.7128,
          'longitude': -74.0060,
        },
        'deliveryPartner': {
          'id': 'partner_001',
          'name': 'Mike Johnson',
          'phone': '+1234567890',
          'vehicle': 'Honda Civic',
          'plateNumber': 'ABC123',
        },
        'trackingHistory': [
          {
            'status': 'order_placed',
            'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
            'description': 'Order placed successfully',
          },
          {
            'status': 'accepted',
            'timestamp': DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
            'description': 'Order accepted by delivery partner',
          },
          {
            'status': 'picked_up',
            'timestamp': DateTime.now().subtract(const Duration(minutes: 30)),
            'description': 'Package picked up from pickup location',
          },
        ],
      };
    } catch (e) {
      throw Exception('Failed to get order tracking: $e');
    }
  }
}