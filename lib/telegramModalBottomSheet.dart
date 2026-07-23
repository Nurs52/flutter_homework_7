import 'package:flutter/material.dart';

class TelegramModalBottomSheet extends StatelessWidget {
  const TelegramModalBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2AABEE),
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void showTelegramBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isDismissible: true,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 16),
            bottomItem(context, icon: Icons.group_add, text: 'Новая Группа'),
            bottomItem(context, icon: Icons.lock, text: 'Закрытая Группа'),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget bottomItem(BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return ListTile(
      leading: Icon(icon, size: 24),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$text выбрано'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Telegram Bottom Sheet')
      , ),floatingActionButton : FloatingActionButton(onPressed:
       () => showTelegramBottomSheet(context),child: const Icon(Icons.add),), 
      body: Center(
        child: Text('Cписок чатов', style: TextStyle(fontSize: 22),),
      ),
    );
  }
}