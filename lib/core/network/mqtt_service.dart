import 'dart:async';
import 'package:smart_pollination_assistant/core/constants/api_constants.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MqttService {
  late MqttServerClient _client;
  final StreamController<Map<String, dynamic>> _sensorStreamController =
      StreamController.broadcast();

  Stream<Map<String, dynamic>> get sensorStream =>
      _sensorStreamController.stream;

  Future<void> connect() async {
    _client = MqttServerClient(ApiConstants.mqttBroker ?? 'localhost', '');
    _client.port = 1883;
    _client.keepAlivePeriod = 20;
    _client.logging(on: false);

    _client.onConnected = () {
      print("MQTT Connected");
    };

    _client.onDisconnected = () {
      print("MQTT Disconnected");
    };

    final connMessage = MqttConnectMessage()
        .withClientIdentifier(
            "flutter_client_${DateTime.now().millisecondsSinceEpoch}")
        .startClean();

    _client.connectionMessage = connMessage;

    try {
      await _client.connect();
    } catch (e) {
      print("MQTT connection error: $e");
      _client.disconnect();
      return;
    }

    if (_client.connectionStatus?.state != MqttConnectionState.connected) {
      print("MQTT failed to connect");
      _client.disconnect();
      return;
    }

    _client.updates?.listen((events) {
      final recMess = events[0].payload as MqttPublishMessage;
      final payload =
          MqttPublishPayload.bytesToStringAsString(recMess.payload.message);

      _sensorStreamController.add(_parsePayload(payload));
    });
  }

  void subscribe(String topic) {
    _client.subscribe(topic, MqttQos.atMostOnce);
  }

  void publish(String topic, String message) {
    final builder = MqttClientPayloadBuilder();
    builder.addString(message);
    _client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
  }

  Map<String, dynamic> _parsePayload(String payload) {
    final parts = payload.split(",");
    return {
      "temperature": double.parse(parts[0]),
      "humidity": double.parse(parts[1]),
      "soilMoisture": double.parse(parts[2]),
      "light": double.parse(parts[3]),
    };
  }

  void disconnect() {
    _client.disconnect();
  }
}
