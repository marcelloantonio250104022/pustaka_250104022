import 'package:flutter/material.dart';

class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool favorit = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: favorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
      icon: Icon(
        favorit ? Icons.favorite : Icons.favorite_border,
        color: favorit ? Colors.red : Colors.grey,
      ),
      onPressed: () {
        setState(() {
          favorit = !favorit;
        });
      },
    );
  }
}
