import 'package:flutter/material.dart';

class ChatDetailsScreen extends StatelessWidget {
  const ChatDetailsScreen({
    super.key,
    required this.name,
    required this.imagePath,
  });

  final String name;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 12, 19, 23),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 31, 44, 52),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 22,
          ),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              foregroundImage: AssetImage(imagePath),
              backgroundColor: Colors.white,
            ),
            const SizedBox(width: 10),
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(
            Icons.videocam,
            color: Colors.white,
            size: 22,
          ),
          SizedBox(width: 16),
          Icon(
            Icons.call,
            color: Colors.white,
            size: 20,
          ),
          SizedBox(width: 16),
          Icon(
            Icons.more_vert,
            color: Colors.white,
            size: 22,
          ),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: const [
                ChatBubble(
                  message: "السلام عليكم",
                  time: "5:10",
                  isMe: false,
                ),
                ChatBubble(
                  message: "وعليكم السلام",
                  time: "5:11",
                  isMe: true,
                ),
                ChatBubble(
                  message: "كيف حالك؟",
                  time: "5:12",
                  isMe: false,
                ),
                ChatBubble(
                  message: "الحمد لله، أنت كيفك؟",
                  time: "5:13",
                  isMe: true,
                ),
              ],
            ),
          ),
          const MessageInputWidget(),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isMe,
  });

  final String message;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: const BoxConstraints(maxWidth: 280),
        decoration: BoxDecoration(
          color: isMe
              ? const Color.fromARGB(255, 0, 92, 75)
              : const Color.fromARGB(255, 31, 44, 52),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              message,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all,
                    color: Color.fromARGB(255, 83, 189, 235),
                    size: 16,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MessageInputWidget extends StatelessWidget {
  const MessageInputWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 12, 19, 23),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.green,
            radius: 24,
            child: IconButton(
              onPressed: () {},
              icon: Transform.rotate(
                angle:
                    3.14159, // 👈 لف الأيقونة بمقدار زاوية 180 درجة (Pi) لتتجه إلى اليسار تماماً
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 31, 44, 52),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                textDirection: TextDirection.rtl,
                style: TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "رسالة",
                  hintTextDirection: TextDirection.rtl,
                  hintStyle: TextStyle(color: Colors.white54),
                  suffixIcon: Icon(
                    Icons.emoji_emotions_outlined,
                    color: Colors.white54,
                  ),
                  prefixIcon: Icon(
                    Icons.attach_file,
                    color: Colors.white54,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
