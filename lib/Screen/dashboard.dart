// lib/Screen/dashboard.dart

import 'package:flutter/material.dart';
import 'package:t5_santy/Model/menu.dart';
import 'package:t5_santy/Screen/detail.dart';

class Halaman extends StatelessWidget {
  const Halaman({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Daftar HP Terbaru",
      home: Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    Menu menu = Menu();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Smartphone"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: menu.hp.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(menu.gambar[index]),
                radius: 24,
              ),
              title: Text(menu.hp[index]),
              subtitle: Text(
                menu.deskripsi[index].split('.')[0] + '...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(hpData: menu, i: index),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
