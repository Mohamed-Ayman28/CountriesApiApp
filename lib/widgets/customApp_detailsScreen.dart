import 'package:countries_app/consts/constants.dart';
import 'package:flutter/material.dart';

class CustomAppBarDetailsScreen extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarDetailsScreen({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      foregroundColor: Colors.blueGrey,
      backgroundColor: appColors.background,
      title: Text(
        text,
        style: const TextStyle(fontFamily: "Stickers", fontSize: 30),
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
