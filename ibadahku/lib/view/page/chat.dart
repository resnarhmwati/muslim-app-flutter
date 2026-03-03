import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/chat_viewmodel.dart';
import '../widget/header.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();

  bool _greeted = false;

  @override
  void initState() {
    super.initState();

    /// ===== GREETING AI OTOMATIS =====
    Future.microtask(() {
      if (!_greeted) {
        context.read<ChatViewModel>().sendGreetingIfNeeded();
        _greeted = true;
      }
    });
  }

  void _sendAction(ChatViewModel viewModel) {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    viewModel.sendMessage(text);
    _controller.clear();

    Future.delayed(const Duration(milliseconds: 150), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChatViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FF),
      body: Column(
        children: [
          /// ===== HEADER =====
          const HeaderWidget(title: "AI Sahabat Muslim"),

          /// ===== CHAT LIST =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                itemCount: viewModel.messages.length,
                itemBuilder: (context, index) {
                  final msg = viewModel.messages[index];
                  final isUser = msg.isUser;

                  return Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 300),
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: isUser
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF9D7BFF),
                                  Color(0xFF6A4CFF),
                                ],
                              )
                            : null,
                        color: isUser ? null : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Text(
                        msg.text,
                        style: TextStyle(
                          fontSize: 14.5,
                          color: isUser ? Colors.white : Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          /// ===== LOADING BAR =====
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: viewModel.isLoading
                ? const Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: LinearProgressIndicator(minHeight: 2),
                  )
                : const SizedBox(),
          ),

          /// ===== INPUT =====
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendAction(viewModel),
                      decoration: InputDecoration(
                        hintText: "Tanya apa saja tentang Islam...",
                        filled: true,
                        fillColor: const Color(0xFFF1F2F6),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF9D7BFF),
                          Color(0xFF6A4CFF),
                        ],
                      ),
                    ),
                    child: IconButton(
                      icon:
                          const Icon(Icons.send, color: Colors.white, size: 18),
                      onPressed: () => _sendAction(viewModel),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}