import 'package:flutter/material.dart';
import 'package:myapp/core/colors/app_colors.dart';
import 'package:myapp/data/models/massage.dart';

class WhatsappMessageWidgets extends StatelessWidget {
  final Message message;
  const WhatsappMessageWidgets({super.key , required this.message});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: message.isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.8,
          ),

          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: message.isSender ? AppColors.gray : AppColors.green,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16),
              topRight: message.isSender ? Radius.circular(0) : Radius.circular(16),
              topLeft: message.isSender ? Radius.circular(16) : Radius.circular(0),
            ),
          ),
          child: Column(
          crossAxisAlignment: message.isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
            if(message.messageText != null)
            Text(message.messageText!,
            textAlign: message.isSender?TextAlign.end:TextAlign.start,
             style: TextStyle(fontSize: 16 ,color: AppColors.white,fontWeight: FontWeight.w500),),
        
             if(message.imagepath!= null)
             SizedBox(height: 16,),
            if (message.imagepath != null)
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
            child:  Image.asset(message.imagepath!,
            width: double.infinity,
           fit: BoxFit.cover,
            )     )
           
          ],
          ),
        ),
      ],
    );
  }
}