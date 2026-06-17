import 'package:dars1/message_page.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {

  final ChatModel chat;

  const ChatPage({
    super.key,
    required this.chat,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {

  TextEditingController controller =
      TextEditingController();

  List<String> messages = [
    "Hello",
    "How are you?",
    "I'm fine",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Row(
          children: [

            CircleAvatar(
              backgroundImage:
                  NetworkImage(widget.chat.image),
            ),

            const SizedBox(width: 10),

            Text(widget.chat.name),
          ],
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),

              itemCount: messages.length,

              itemBuilder: (context, index) {

                return Align(

                  alignment: index % 2 == 0
                      ? Alignment.centerLeft
                      : Alignment.centerRight,

                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(
                      vertical: 5,
                    ),

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: index % 2 == 0
                          ? Colors.grey.shade300
                          : Colors.blue,

                      borderRadius:
                          BorderRadius.circular(15),
                    ),

                    child: Text(
                      messages[index],

                      style: TextStyle(
                        color: index % 2 == 0
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(10),

            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,

                    decoration: InputDecoration(
                      hintText: "Message...",

                      filled: true,
                      fillColor: Colors.grey.shade200,

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(30),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                CircleAvatar(
                  backgroundColor: Colors.blue,

                  child: IconButton(

                    onPressed: () {

                      if (controller.text.isNotEmpty) {

                        setState(() {

                          messages.add(
                            controller.text,
                          );
                        });

                        controller.clear();
                      }
                    },

                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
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

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [

          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black87,
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const Icon(
                    Icons.flash_on,
                    color: Colors.white,
                    size: 28,
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,

            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 30,
                left: 25,
                right: 25,
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                crossAxisAlignment:
                    CrossAxisAlignment.center,

                children: [

                  Container(
                    width: 55,
                    height: 55,

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(12),

                      image: const DecorationImage(
                        image: NetworkImage(
                          "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    width: 85,
                    height: 85,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 6,
                      ),
                    ),

                    child: Center(
                      child: Container(
                        width: 68,
                        height: 68,

                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.cameraswitch,
                    color: Colors.white,
                    size: 35,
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