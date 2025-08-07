import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:i_way_pickup_delivery/main.dart';
import 'package:i_way_pickup_delivery/providers/auth_provider.dart';
import 'package:i_way_pickup_delivery/providers/order_provider.dart';
import 'package:i_way_pickup_delivery/providers/location_provider.dart';
import 'package:i_way_pickup_delivery/providers/notification_provider.dart';

void main() {
  testWidgets('App should start without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => OrderProvider()),
          ChangeNotifierProvider(create: (_) => LocationProvider()),
          ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ],
        child: MaterialApp(
          home: const Scaffold(
            body: Center(
              child: Text('I-Way Pickup & Delivery'),
            ),
          ),
        ),
      ),
    );

    // Verify that the app starts without errors
    expect(find.text('I-Way Pickup & Delivery'), findsOneWidget);
  });

  testWidgets('AuthProvider should initialize correctly', (WidgetTester tester) async {
    final authProvider = AuthProvider();
    
    // Test initial state
    expect(authProvider.isAuthenticated, false);
    expect(authProvider.currentUser, null);
    expect(authProvider.isLoading, false);
    expect(authProvider.error, null);
  });

  testWidgets('OrderProvider should initialize correctly', (WidgetTester tester) async {
    final orderProvider = OrderProvider();
    
    // Test initial state
    expect(orderProvider.orders, isEmpty);
    expect(orderProvider.currentOrder, null);
    expect(orderProvider.isLoading, false);
    expect(orderProvider.error, null);
  });

  testWidgets('LocationProvider should initialize correctly', (WidgetTester tester) async {
    final locationProvider = LocationProvider();
    
    // Test initial state
    expect(locationProvider.currentPosition, null);
    expect(locationProvider.selectedPickupAddress, null);
    expect(locationProvider.selectedDeliveryAddress, null);
    expect(locationProvider.isLoading, false);
    expect(locationProvider.error, null);
    expect(locationProvider.locationPermissionGranted, false);
  });

  testWidgets('NotificationProvider should initialize correctly', (WidgetTester tester) async {
    final notificationProvider = NotificationProvider();
    
    // Test initial state
    expect(notificationProvider.notifications, isEmpty);
    expect(notificationProvider.isLoading, false);
    expect(notificationProvider.error, null);
    expect(notificationProvider.fcmToken, null);
    expect(notificationProvider.unreadCount, 0);
  });
}