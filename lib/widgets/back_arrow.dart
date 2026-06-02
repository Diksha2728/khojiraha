import 'package:flutter/material.dart';

class BackArrow extends StatelessWidget {
  final VoidCallback? onPressed;
  
  const BackArrow({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () => Navigator.pop(context),
      icon: const Icon(
        Icons.arrow_back_ios,
        color: Colors.white,
        size: 20,
      ),
      padding: EdgeInsets.zero,
      alignment: Alignment.centerLeft,
      constraints: const BoxConstraints(),
    );
  }
}