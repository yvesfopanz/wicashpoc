import 'package:flutter/material.dart';

class NavigationHelper {
  NavigationHelper._();

  static final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  static GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  static NavigatorState? get _navigator => _navigatorKey.currentState;

  // ==================== BASIC NAVIGATION ====================

  /// Push a new page
  static Future<T?> push<T>(Widget page) async {
    if (_navigator == null) return null;
    return await _navigator!.push<T>(MaterialPageRoute(builder: (context) => page));
  }

  /// Push and replace current page
  static Future<T?> pushReplacement<T>(Widget page) async {
    if (_navigator == null) return null;
    return await _navigator!.pushReplacement<T, dynamic>(MaterialPageRoute(builder: (context) => page));
  }

  /// Push and remove all previous pages
  static Future<T?> pushAndClearStack<T>(Widget page) async {
    if (_navigator == null) return null;
    return await _navigator!.pushAndRemoveUntil<T>(MaterialPageRoute(builder: (context) => page), (route) => false);
  }

  /// Pop current page
  static void pop<T>([T? result]) {
    if (_navigator == null) return;
    _navigator!.pop(result);
  }

  /// Pop to root (home screen)
  static void popToRoot() {
    if (_navigator == null) return;
    _navigator!.popUntil((route) => route.isFirst);
  }

  /// Check if can pop
  static bool canPop() {
    if (_navigator == null) return false;
    return _navigator!.canPop();
  }
}
