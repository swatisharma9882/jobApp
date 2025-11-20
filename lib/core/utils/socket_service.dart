import 'dart:async';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  static final SocketService _instance = SocketService._internal();

  factory SocketService() => _instance;

  SocketService._internal();

  IO.Socket? socket;

  /// Stream controller for incoming socket events
  final StreamController<dynamic> _messageController = StreamController<dynamic>.broadcast();

  /// Public stream to listen for messages
  Stream<dynamic> get messageStream => _messageController.stream;

  /// Connect socket
  void connect(String userId, String token) {
    if (socket != null && socket!.connected) return;

    socket = IO.io(
      ApiConstants.socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableAutoConnect()
          .setAuth({'userId': userId})
          .enableReconnection()
          .build(),
    );

    socket!.onConnect((_) => AppLogger.instance.i('Socket connected: ${socket!.id}'));
    socket!.onDisconnect((_) => AppLogger.instance.i('Socket disconnected'));
    socket!.onConnectError((err) => AppLogger.instance.i('Connect error: $err'));

    socket!.on('receive_event', (data) {
      AppLogger.instance.i('Received socket data: $data');
      _messageController.add(data);
    });
  }

  /// Send message
  void sendMessage(String roomId, String message) {
    if (socket != null && socket!.connected) {
      socket!.emit('send_message', {'roomId': roomId, 'message': message});
      AppLogger.instance.i('Message sent: $message');
    } else {
      AppLogger.instance.w('Socket not connected, message not sent.');
    }
  }

  /// Disconnect socket
  void disconnect() {
    socket?.disconnect();
    socket = null;
  }

  bool get isConnected => socket?.connected ?? false;

  /// Dispose stream
  void dispose() {
    _messageController.close();
  }
}
