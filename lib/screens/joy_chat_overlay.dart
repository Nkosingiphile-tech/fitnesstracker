import 'package:flutter/material.dart';

// This helper function triggers the slide-up animation
void showJoyChat(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: const _JoyChatUI(),
    ),
  );
}

class _JoyChatUI extends StatelessWidget {
  const _JoyChatUI();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85, // Takes up 85% of the screen
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F24), // Dark Navy Background
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(color: const Color(0xFF6D48FF).withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6D48FF).withOpacity(0.15),
            blurRadius: 40,
            offset: const Offset(0, -10),
          )
        ],
      ),
      child: Column(
        children: [
          // 1. DRAG HANDLE & HEADER
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6D48FF).withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.auto_awesome, color: Color(0xFF6D48FF), size: 20),
                        ),
                        const SizedBox(width: 12),
                        const Text('Joy AI', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white54),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
              ],
            ),
          ),
          
          Divider(height: 1, color: Colors.white.withOpacity(0.05)),

          // 2. CHAT HISTORY (MOCK DATA)
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              children: const [
                _JoyBubble(
                  text: 'Hi Nkosi! I am accumulating your BMR in the background. What are we logging for lunch?',
                ),
                SizedBox(height: 16),
                _UserBubble(
                  text: 'I had 300ml of maize meal and 2 boiled eggs.',
                ),
                SizedBox(height: 16),
                _JoyBubble(
                  text: 'Got it. Converting 300ml of maize meal yields roughly 192g. Here is what I am adding to your journal:',
                  showActionCard: true,
                ),
              ],
            ),
          ),

          // 3. INPUT BAR (WITH SEND AND MIC BUTTONS)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF161C33),
              border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
            ),
            child: Row(
              children: [
                // Text Field with integrated Send Button
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(left: 16, right: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A0F24),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Message Joy...',
                              hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.send_rounded, color: Color(0xFF3B82F6)),
                          onPressed: () {
                            // Logic to send text message goes here
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                
                // Glowing Microphone Button
                GestureDetector(
                  onTap: () {
                    // Logic to start voice recording goes here
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6D48FF), Color(0xFF18C0FF)], // Purple to Cyan
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF18C0FF).withOpacity(0.4), 
                          blurRadius: 12, 
                          offset: const Offset(0, 4)
                        )
                      ],
                    ),
                    child: const Icon(Icons.mic, color: Colors.white, size: 24),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- HELPER WIDGETS FOR CHAT BUBBLES ---

class _UserBubble extends StatelessWidget {
  final String text;
  const _UserBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(left: 40),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          color: Color(0xFF3B82F6), // Blue User Bubble
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(4),
          ),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.4)),
      ),
    );
  }
}

class _JoyBubble extends StatelessWidget {
  final String text;
  final bool showActionCard;
  const _JoyBubble({required this.text, this.showActionCard = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(right: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF161C33), // Navy Joy Bubble
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                  bottomLeft: Radius.circular(4),
                ),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.4)),
            ),
            if (showActionCard) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF6D48FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF6D48FF).withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Color(0xFF6D48FF)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Lunch Logged', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('+450 kcal total', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}