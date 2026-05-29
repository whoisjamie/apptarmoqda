import 'package:flutter/material.dart';

class SaveJobButton extends StatelessWidget {
  const SaveJobButton({this.isSaved = false, this.onTap, super.key});

  final bool isSaved;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      tooltip: isSaved ? 'Saqlanganlardan olib tashlash' : 'Ishni saqlash',
      onPressed: onTap,
      icon: Icon(
        isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
      ),
    );
  }
}
