import 'package:dars1/chat_page.dart';
import 'package:flutter/material.dart';

class ChatModel {
  final String name;
  final String message;
  final String time;
  final String image;

  ChatModel({
    required this.name,
    required this.message,
    required this.time,
    required this.image,
  });
}

class MessagesPage extends StatelessWidget {
  MessagesPage({super.key});

  final List<ChatModel> chats = [

    ChatModel(
      name: "Joshua",
      message: "Have a nice day bro!",
      time: "now",
      image: "https://avatars.mds.yandex.net/i?id=7c0c941ac0507ca654a1abe5f0d7e2e7cf01150b-12653362-images-thumbs&n=13",
    ),

    ChatModel(
      name: "Murod",
      message: "Qalesan",
      time: "2m",
      image: "https://avatars.mds.yandex.net/i?id=388b506a7a4b3bcaa12e3c85d593eaafbd595521-5664890-images-thumbs&n=13",
    ),

    ChatModel(
      name: "Martin",
      message: "See you tomorrow",
      time: "15m",
      image: "https://avatars.mds.yandex.net/i?id=95c13dbeadaa07e6d5767db391f9a18f62aeeee6-12377022-images-thumbs&n=13",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: const Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),

        title: const Text(
          "jacob_w",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: const [

          Padding(
            padding: EdgeInsets.only(right: 15),

            child: Icon(
              Icons.add,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),

            child: Container(
              height: 45,

              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),

              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  hintText: "Search",
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: chats.length,

              itemBuilder: (context, index) {

                final chat = chats[index];

                return InkWell(

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatPage(chat: chat),
                      ),
                    );
                  },

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),

                    child: Row(
                      children: [

                        CircleAvatar(
                          radius: 30,
                          backgroundImage:
                              NetworkImage(chat.image),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [

                              Text(
                                chat.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                chat.message,
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Column(
                          children: [

                            Text(chat.time),

                            const SizedBox(height: 8),

                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const CameraPage(),
                                  ),
                                );
                              },

                              child: const Icon(
                                Icons.camera_alt_outlined,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}