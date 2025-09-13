import 'package:flutter/material.dart';
import 'package:myapp/core/colors/app_colors.dart';

class WhatsappBottomChatTextField extends StatelessWidget {
  const WhatsappBottomChatTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
  Expanded(
  child: TextField(
    style: TextStyle(
      fontSize: 12,
      color: AppColors.white,
      fontWeight: FontWeight.w500,
    ),
    cursorColor: AppColors.white,
    decoration: InputDecoration(
      prefixIcon: Icon(Icons.camera_alt_outlined, color: AppColors.white),
      suffixIcon: Transform.rotate(
        angle: -45,
       child: Icon(Icons.send, color: AppColors.white),),
      hintText: "Type a message",
      hintStyle: TextStyle(
        fontSize: 12,
        color: AppColors.white,
        fontWeight: FontWeight.w500,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: AppColors.green, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: AppColors.green, width: 1),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: AppColors.green, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100),
        borderSide: BorderSide(color: AppColors.green, width: 1), 
      ),
    ),
  ),
),

          FilledButton(onPressed:(){}, 
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.green,
            shape: CircleBorder(),
            padding: EdgeInsets.all(16),
          ),
          child: Icon(Icons.mic,size:24),
          ),
        ],
      ),
    );
  }
}