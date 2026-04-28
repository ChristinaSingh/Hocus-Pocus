import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:record/record.dart';
import 'package:permission_handler/permission_handler.dart';

class VoiceStreamPage extends StatefulWidget {
  const VoiceStreamPage({super.key});

  @override
  State<VoiceStreamPage> createState() => _VoiceStreamPageState();
}

class _VoiceStreamPageState extends State<VoiceStreamPage> {
  WebSocketChannel? channel;
  final recorder = AudioRecorder();
  StreamSubscription<Uint8List>? audioStreamSubscription;
  bool isRecording = false;
  bool isConnected = false;
  String serverMessage = "Waiting for connection...";

  // Live transcription text
  String liveTranscription = "";
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _connectWebSocket();
  }

  /// 🔹 Connect WebSocket
  void _connectWebSocket() {
    try {
      channel = WebSocketChannel.connect(
        Uri.parse('wss://python.aitechnotech.in/clgnerd/ws/mobile-transcribe'),
      );

      setState(() {
        isConnected = true;
        serverMessage = "Connected to server";
      });

      /// 🔹 Receive server messages
      channel!.stream.listen(
        (message) {
          debugPrint("SERVER: $message");

          setState(() {
            // Append new transcription
            if (message.toString().isNotEmpty) {
              if (liveTranscription.isEmpty) {
                liveTranscription = message.toString();
              } else {
                liveTranscription += " ${message.toString()}";
              }

              serverMessage = "Receiving transcription...";

              // Auto-scroll to bottom
              Future.delayed(const Duration(milliseconds: 100), () {
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    _scrollController.position.maxScrollExtent,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                }
              });
            }
          });
        },
        onError: (error) {
          debugPrint("WebSocket Error: $error");
          setState(() {
            isConnected = false;
            serverMessage = "Connection Error: $error";
          });
        },
        onDone: () {
          debugPrint("WebSocket Closed");
          setState(() {
            isConnected = false;
            serverMessage = "Connection Closed";
          });
        },
      );
    } catch (e) {
      debugPrint("Connection Failed: $e");
      setState(() {
        isConnected = false;
        serverMessage = "Failed to connect: $e";
      });
    }
  }

  /// 🎙 Start Recording & Streaming
  Future<void> startRecording() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Microphone permission required")),
      );
      return;
    }

    if (isRecording) return;

    if (!isConnected || channel == null) {
      _connectWebSocket();
      await Future.delayed(const Duration(seconds: 1));
    }

    try {
      if (!await recorder.hasPermission()) {
        debugPrint("No recording permission");
        return;
      }

      setState(() {
        liveTranscription = "";
        serverMessage = "Recording started...";
        isRecording = true;
      });

      // Start streaming directly - no file path needed
      final stream = await recorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        ),
      );

      audioStreamSubscription = stream.listen(
        (Uint8List data) {
          if (channel != null && isConnected) {
            channel!.sink.add(data);
          }
        },
        onError: (error) {
          debugPrint("Audio Stream Error: $error");
          stopRecording();
        },
      );
    } catch (e) {
      debugPrint("Recording Error: $e");
      setState(() => isRecording = false);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Recording failed: $e")));
      }
    }
  }

  /// ⏹ Stop Recording
  Future<void> stopRecording() async {
    if (!isRecording) return;

    try {
      // Cancel audio stream subscription
      await audioStreamSubscription?.cancel();
      audioStreamSubscription = null;

      // Stop recorder
      await recorder.stop();

      // Send stop message
      if (channel != null && isConnected) {
        channel!.sink.add('{"type":"stop"}');
      }

      setState(() {
        isRecording = false;
        serverMessage = "Recording stopped";
      });

      debugPrint("Recording stopped");
    } catch (e) {
      debugPrint("Stop Recording Error: $e");
    }
  }

  /// Clear transcription
  void clearTranscription() {
    setState(() {
      liveTranscription = "";
      serverMessage = "Transcription cleared";
    });
  }

  @override
  void dispose() {
    audioStreamSubscription?.cancel();
    recorder.dispose();
    channel?.sink.close();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Speech to Text"),
        backgroundColor: Colors.blue,
        actions: [
          if (liveTranscription.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: clearTranscription,
              tooltip: "Clear transcription",
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Connection Status Bar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: isConnected ? Colors.green[100] : Colors.red[100],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isConnected ? Icons.check_circle : Icons.error,
                    color: isConnected ? Colors.green : Colors.red,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isConnected ? "Connected" : "Disconnected",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isConnected ? Colors.green[900] : Colors.red[900],
                    ),
                  ),
                ],
              ),
            ),

            // Recording Status Indicator
            if (isRecording)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: Colors.red[50],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.5),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Recording... Speak now",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

            // Live Transcription Display
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.text_fields, color: Colors.grey[700]),
                        const SizedBox(width: 8),
                        const Text(
                          "Live Transcription:",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Expanded(
                      child: liveTranscription.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.mic_none,
                                    size: 64,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    "Press 'Start Recording' to begin",
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : SingleChildScrollView(
                              controller: _scrollController,
                              child: SelectableText(
                                liveTranscription,
                                style: const TextStyle(
                                  fontSize: 18,
                                  height: 1.5,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),

            // Status Message
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                serverMessage,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Control Buttons
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isRecording ? null : startRecording,
                      icon: const Icon(Icons.mic),
                      label: const Text("Start Recording"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: isRecording ? stopRecording : null,
                      icon: const Icon(Icons.stop),
                      label: const Text("Stop Recording"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Reconnect Button
            if (!isConnected)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextButton.icon(
                  onPressed: _connectWebSocket,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reconnect to Server"),
                  style: TextButton.styleFrom(foregroundColor: Colors.blue),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
