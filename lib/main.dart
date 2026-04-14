import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/chip_widget.dart';
import 'package:flutter_application_1/widgets/header_widget.dart';
import 'package:flutter_application_1/widgets/quest_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ DATA QUEST (DINAMIS)
    final List<Map<String, String>> questList = [
      {"title": "Memburu Minion", "reward": "20 Gold"},
      {"title": "Membunuh Monster", "reward": "50 Gold"},
      {"title": "Melawan Musuh", "reward": "100 Gold"},
    ];

    return MaterialApp(
      title: 'Advanture Guild',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Adventure maniaa",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: Colors.blueAccent,
        ),
        body: SingleChildScrollView(
          // ✅ FIX OVERFLOW
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                const HeaderWidget(
                  name: "Nama Saya",
                  level: 10,
                  role: "Fighter",
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    ChipWidget(
                      bg: Colors.brown,
                      icon: Icons.favorite,
                      color: Colors.red,
                      label: "Mana : ",
                      value: "100",
                    ),
                    const SizedBox(width: 8),
                    ChipWidget(
                      bg: Colors.red,
                      icon: Icons.favorite,
                      color: Colors.blue,
                      label: "Mana : ",
                      value: "100",
                    ),
                    const SizedBox(width: 8),
                    ChipWidget(
                      bg: Colors.blue,
                      icon: Icons.favorite,
                      color: Colors.yellow,
                      label: "Mana : ",
                      value: "100",
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                const Text("Quest list"),

                const SizedBox(height: 10),

                // ✅ QUEST DINAMIS
                Column(
                  children: questList.map((quest) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: QuestWidget(
                        title: quest["title"]!,
                        reward: quest["reward"]!,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
