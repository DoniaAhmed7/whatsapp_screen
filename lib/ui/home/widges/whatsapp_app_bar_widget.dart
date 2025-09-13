import 'package:flutter/material.dart';
import 'package:myapp/core/colors/app_colors.dart';

class WhatsappAppBarWidget extends StatelessWidget implements PreferredSizeWidget{
  const WhatsappAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.green,
      leading: Icon(Icons.arrow_back_ios_new_outlined, color: AppColors.white),
      titleSpacing: 0,
      title: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(1000),
            child: Image.asset(
              "assets/images/profile_image.png",
              height: 50,
              width: 50,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 8),
          Text(
            "John Safwat",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.call, color: AppColors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.videocam_rounded, color: AppColors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.more_vert, color: AppColors.white),
        ),
      ],
    );
  }
  @override
  Size get preferredSize => Size(0,56);
}
