import 'package:flutter/material.dart';
import 'package:myapp/core/colors/app_colors.dart';
import 'package:myapp/data/models/massage.dart';
import 'package:myapp/ui/home/widges/whatsapp_app_bar_widget.dart';
import 'package:myapp/ui/home/widges/whatsapp_bottom_chat_text_field.dart';
import 'package:myapp/ui/home/widges/whatsapp_message_widgets.dart';

// ignore: must_be_immutable
class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  List<Message> messages = [
    Message(isSender: false , messageText: "hello"),
    Message(isSender: true , messageText: "hello!"),
    Message(isSender: false , messageText: "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!"),
    Message(isSender: false , messageText: "what a Great Content Tp learn Flutter", imagepath: 'assets/images/route_logo_image.png'),
    Message(isSender: true, messageText: "what a Great Content Tp learn Flutter"),
    
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.black,
        image: DecorationImage(
          image: AssetImage("assets/images/background_pattern.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: WhatsappAppBarWidget(),
        body: Column(
          children: [
            Expanded(child: ListView.separated(
              padding: EdgeInsets.all(16),
              itemBuilder: (context , index)=> WhatsappMessageWidgets(message: messages[index],),
               separatorBuilder: (context , index)=> SizedBox(height: 16,),
                itemCount: messages.length,),),
            WhatsappBottomChatTextField(),
          ],
        ),
      ),
    );
  }
}
