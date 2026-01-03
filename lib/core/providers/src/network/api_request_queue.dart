import 'dart:async';
import 'dart:collection';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_request_queue.g.dart';

/// A simple FIFO queue that ensures each requestFn
/// completes before the next one starts.
class ApiRequestQueue {
  bool _isProcessing = false;
  final Queue<_QueueItem> _queue = Queue<_QueueItem>();

  /// Enqueue a new Dio request. Returns a Future that
  /// completes when that request finishes.
  Future<Response> enqueue(Future<Response> Function() requestFn) {
    final completer = Completer<Response>();
    _queue.add(_QueueItem(requestFn, completer));
    _processNext();
    return completer.future;
  }

  void _processNext() {
    if (_isProcessing || _queue.isEmpty) return;

    _isProcessing = true;
    final item = _queue.removeFirst();

    item.requestFn().then(item.completer.complete).catchError(item.completer.completeError).whenComplete(() {
      _isProcessing = false;
      _processNext();
    });
  }
}

class _QueueItem {
  final Future<Response> Function() requestFn;
  final Completer<Response> completer;

  _QueueItem(this.requestFn, this.completer);
}

/// Riverpod provider for [ApiRequestQueue].
@riverpod
ApiRequestQueue apiRequestQueue(Ref ref) {
  return ApiRequestQueue();
}
