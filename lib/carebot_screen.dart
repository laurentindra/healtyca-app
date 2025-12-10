import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

class CareBotScreen extends StatefulWidget {
  const CareBotScreen({super.key});

  @override
  State<CareBotScreen> createState() => _CareBotScreenState();
}

class _CareBotScreenState extends State<CareBotScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<({String? text, bool isUser})> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _sendMessage() async {
    final message = _textController.text;
    if (message.isEmpty) return;

    setState(() {
      _messages.add((text: message, isUser: true));
      _isLoading = true;
    });
    _textController.clear();
    _scrollToBottom();

    // Simulate thinking delay
    await Future.delayed(const Duration(seconds: 1));

    final response = _getBotResponse(message);

    if (mounted) {
      setState(() {
        _messages.add((text: response, isUser: false));
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  String _getBotResponse(String input) {
    final lowerInput = input.toLowerCase();

    // Local "Brain" Logic
    if (lowerInput.contains('hello') || lowerInput.contains('hi') || lowerInput.contains('hey')) {
      return "Hello! I am CareBot. How can I help you with your health today?";
    }
    if (lowerInput.contains('headache') || lowerInput.contains('head ache')) {
      return "**Headache Relief Tips:**\n\n1. Drink plenty of water.\n2. Rest in a quiet, dark room.\n3. Try a cold or warm compress.\n4. If it persists, consult a doctor.";
    }
    if (lowerInput.contains('fever') || lowerInput.contains('temperature')) {
      return "**Fever Advice:**\n\n- Stay hydrated.\n- Rest and stay cool.\n- Monitor your temperature.\n- Seek medical attention if it exceeds 39°C (102°F).";
    }
    if (lowerInput.contains('diet') || lowerInput.contains('food') || lowerInput.contains('eat')) {
      return "**Healthy Eating:**\n\n- Eat plenty of fruits and vegetables.\n- Choose whole grains.\n- Limit sugar and salt.\n- Stay hydrated!";
    }
    if (lowerInput.contains('sleep') || lowerInput.contains('insomnia') || lowerInput.contains('tired')) {
      return "**Sleep Hygiene:**\n\n- Stick to a sleep schedule.\n- Avoid screens before bed.\n- Keep your room cool and dark.\n- Avoid caffeine late in the day.";
    }
    if (lowerInput.contains('exercise') || lowerInput.contains('workout') || lowerInput.contains('run')) {
      return "**Exercise Tips:**\n\n- Aim for at least 30 minutes a day.\n- Mix cardio and strength training.\n- Listen to your body.\n- Stay hydrated during workouts.";
    }
    if (lowerInput.contains('thank') || lowerInput.contains('thanks')) {
      return "You're welcome! Stay healthy! 💚";
    }

    // Default Fallback
    return "I'm still learning! currently I can help with topics like:\n- Headaches\n- Fever\n- Diet\n- Sleep\n- Exercise\n\nTry asking about one of those!";
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // 1. Curved Header Background (Static)
            ClipPath(
              clipper: HeaderCurvedClipper(),
              child: Container(
                height: 300,
                color: const Color(0xFFC6F4D6),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Text(
                        'CareBot',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Back Button
            Positioned(
              top: 50,
              left: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
              ),
            ),
            
            // 2. Chat Area
            Positioned(
              top: 100, // Below header
              bottom: 80, // Above input bar
              left: 0,
              right: 0,
              child: _messages.isEmpty 
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white, width: 2),
                           boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Text(
                          'Hello, Laurent!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Image.asset('assets/logo-health.png', height: 70),
                      const SizedBox(height: 20),
                      Text(
                            'Prevent health problems before\nthey become serious.\nCareBot is ready to help you\nstarting now.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14, 
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[600],
                              height: 1.5,
                            ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  itemCount: _isLoading ? _messages.length + 1 : _messages.length,
                  itemBuilder: (context, index) {
                    if (index == _messages.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                         child: Row(
                           children: [
                             const CircleAvatar(
                               backgroundColor: Colors.transparent,
                               child: Icon(Icons.smart_toy, color: Colors.green),
                             ),
                             const SizedBox(width: 8),
                             Expanded(
                              child: Text(
                                'Thinking...',
                                style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic),
                              ),
                             ),
                           ],
                         ),
                      );
                    }

                    final msg = _messages[index];
                    return Align(
                      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        padding: const EdgeInsets.all(12),
                        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                        decoration: BoxDecoration(
                          color: msg.isUser ? const Color(0xFFC6F4D6) : Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(20),
                            topRight: const Radius.circular(20),
                            bottomLeft: msg.isUser ? const Radius.circular(20) : Radius.zero,
                            bottomRight: msg.isUser ? Radius.zero : const Radius.circular(20),
                          ),
                          boxShadow: [
                             BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: msg.isUser 
                          ? Text(msg.text ?? '', style: const TextStyle(color: Colors.black87))
                          : MarkdownBody(data: msg.text ?? ''),
                      ),
                    );
                  },
                ),
            ),


            // 3. Bottom Input Bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                color: Colors.white,
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      // Plus Button (Placeholder)
                      Container(
                        height: 45,
                        width: 45,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE0E0E0),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add, color: Colors.grey),
                      ),
                      const SizedBox(width: 10),
                      // Input Field
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: TextField(
                            controller: _textController,
                            decoration: const InputDecoration(
                              hintText: 'Ask CareBot...',
                              border: InputBorder.none,
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Send Button
                      GestureDetector(
                        onTap: _sendMessage,
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE8F5E9),
                            shape: BoxShape.circle,
                          ),
                          child: _isLoading 
                           ? const Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2, color: Colors.green))
                           : const Icon(Icons.send_rounded, color: Color(0xFF4CAF50)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeaderCurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 60);
    var firstControlPoint = Offset(size.width / 2, size.height + 40);
    var firstEndPoint = Offset(size.width, size.height - 60);
    
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
