import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/list_view.dart';

import '../service/chat_room_service.dart';

class ChatRoomScreen extends StatefulWidget {
  const ChatRoomScreen({super.key});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  late PusherService pusherService;
  List<String> messages = []; // List to hold the chat messages

  @override
  void initState() {
    super.initState();
    pusherService = PusherService();
    pusherService.pusher.connect();
    // You can listen for new messages from Pusher
    pusherService.channel.bind('new-message', (event) {
      setState(() {
        messages.add(event?.data ??''); // Add the new message to the list
      });
    });
  }

  @override
  void dispose() {
    pusherService.disconnect(); // Disconnect when leaving the screen
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 220.dp,
            child: CustomListView(
                listOfData: const ['1', '2'],
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                itemBuilder: (context, group, index) {
                  return Container(
                    margin: EdgeInsets.only(top: 8,right: 16,bottom: 8),
                    // height: 220.dp,
                    width: 180.dp,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.outlineColor)
                    ),
                  );
                }),
          )
        ],
      ),
    );
  }
}
