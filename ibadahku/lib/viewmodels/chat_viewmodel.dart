import 'package:flutter/material.dart';
import 'package:ibadahku/model/chat_message_model.dart';
import 'package:ibadahku/services/gemini_services.dart';

class ChatViewModel extends ChangeNotifier {
  final GeminiService _geminiService;

  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  bool _hasGreeted = false;

  ChatViewModel(this._geminiService);

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;

  // ================= GREETING =================
  void sendGreetingIfNeeded() {
    if (_hasGreeted) return;

    _messages.add(
      ChatMessage(
        text:
            "Assalamu’alaikum 👋\n\nSaya AI Sahabat Muslim.\nSilakan tanya apa saja seputar Islam.",
        isUser: false,
      ),
    );

    _hasGreeted = true;
    notifyListeners();
  }

  // ================= SEND USER MESSAGE =================
  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // User message
    _messages.add(ChatMessage(text: text, isUser: true));
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _geminiService.getResponse(text);

      _messages.add(
        ChatMessage(text: response, isUser: false),
      );
    } catch (e) {
      _messages.add(
        ChatMessage(
          text: "Terjadi kesalahan. Silakan coba lagi.",
          isUser: false,
        ),
      );
    }

    _isLoading = false;
    notifyListeners();
  }
}