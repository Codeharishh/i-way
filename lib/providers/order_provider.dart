import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  List<Order> _orders = [];
  Order? _currentOrder;
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  Order? get currentOrder => _currentOrder;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final OrderService _orderService = OrderService();

  // Get orders by status
  List<Order> getOrdersByStatus(OrderStatus status) {
    return _orders.where((order) => order.status == status).toList();
  }

  // Get orders for specific user
  List<Order> getOrdersForUser(String userId) {
    return _orders.where((order) => order.customerId == userId).toList();
  }

  // Get orders for delivery partner
  List<Order> getOrdersForDeliveryPartner(String partnerId) {
    return _orders.where((order) => order.deliveryPartnerId == partnerId).toList();
  }

  Future<void> fetchOrders({String? userId, String? partnerId}) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      if (userId != null) {
        _orders = await _orderService.getOrdersForUser(userId);
      } else if (partnerId != null) {
        _orders = await _orderService.getOrdersForDeliveryPartner(partnerId);
      } else {
        _orders = await _orderService.getAllOrders();
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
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
      _isLoading = true;
      _error = null;
      notifyListeners();

      final order = await _orderService.createOrder(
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
      );

      if (order != null) {
        _orders.add(order);
        _currentOrder = order;
      }

      return order;
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final success = await _orderService.updateOrderStatus(orderId, status);
      
      if (success) {
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(status: status);
          
          // Update timestamps based on status
          if (status == OrderStatus.pickedUp) {
            _orders[orderIndex] = _orders[orderIndex].copyWith(
              actualPickupTime: DateTime.now(),
            );
          } else if (status == OrderStatus.delivered) {
            _orders[orderIndex] = _orders[orderIndex].copyWith(
              actualDeliveryTime: DateTime.now(),
            );
          }
        }
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> acceptOrder(String orderId, String deliveryPartnerId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final success = await _orderService.acceptOrder(orderId, deliveryPartnerId);
      
      if (success) {
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(
            deliveryPartnerId: deliveryPartnerId,
            status: OrderStatus.accepted,
          );
        }
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> uploadPickupImage(String orderId, String imagePath) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final success = await _orderService.uploadPickupImage(orderId, imagePath);
      
      if (success) {
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(
            pickupImage: imagePath,
          );
        }
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> uploadDeliveryImage(String orderId, String imagePath) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final success = await _orderService.uploadDeliveryImage(orderId, imagePath);
      
      if (success) {
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(
            deliveryImage: imagePath,
          );
        }
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> rateOrder(String orderId, double rating, String review) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final success = await _orderService.rateOrder(orderId, rating, review);
      
      if (success) {
        final orderIndex = _orders.indexWhere((order) => order.id == orderId);
        if (orderIndex != -1) {
          _orders[orderIndex] = _orders[orderIndex].copyWith(
            rating: rating,
            review: review,
          );
        }
      }

      return success;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Order?> getOrderById(String orderId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final order = await _orderService.getOrderById(orderId);
      _currentOrder = order;
      return order;
    } catch (e) {
      _error = e.toString();
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCurrentOrder(Order order) {
    _currentOrder = order;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}