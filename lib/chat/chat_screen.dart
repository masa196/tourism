import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'chat_controller.dart';

class ChatScreen extends StatelessWidget {
  final int adminId;
  final ScrollController _scrollController = ScrollController();

  ChatScreen({required this.adminId});

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.put(ChatController(adminId));

    return Scaffold(
      appBar: AppBar(
        title: Text('Chat'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (_scrollController.hasClients) {
                  _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
                }
              });
              return ListView.builder(
                controller: _scrollController,
                itemCount: chatController.messages.length,
                itemBuilder: (context, index) {
                  final message = chatController.messages[index];
                  final isAdminMessage = message['sender_type'] == 'admin';
                  final messageText = message['message'] ?? 'Message content is null';
                  final senderType = message['sender_type'] ?? 'unknown';
                  final senderName = message['sender_name'] ?? 'unknown';
                  final createdAt = message['created_at'] ?? 'Time not available';

                  return Align(
                    alignment: isAdminMessage ? Alignment.centerLeft : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isAdminMessage ? Colors.grey[300] : Colors.blue[300],
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: isAdminMessage ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$senderType: $senderName',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isAdminMessage ? Colors.black : Colors.white,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            messageText,
                            style: TextStyle(
                              color: isAdminMessage ? Colors.black : Colors.white,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            createdAt,
                            style: TextStyle(
                              fontSize: 12,
                              color: isAdminMessage ? Colors.black54 : Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: chatController.messageController,
                    decoration: InputDecoration(
                      hintText: 'Enter your message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      fillColor: Colors.grey[200],
                      filled: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    final messageText = chatController.messageController.text;
                    if (messageText.isNotEmpty) {
                      chatController.sendMessage(messageText);
                      chatController.messageController.clear();
                    } else {
                      print("Message text is empty");
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
