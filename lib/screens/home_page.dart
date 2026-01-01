import 'package:flutter/material.dart';
import 'package:flutter_gmail_ui_clone/main.dart';
import 'package:flutter_gmail_ui_clone/data/messages.dart';


class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GmailDarkColors.background,
      drawer: Drawer(
        backgroundColor: GmailDarkColors.surface,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 20),
              child: Text(
                'Gmail',
                style: TextStyle(
                  color: GmailDarkColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Divider(color: GmailDarkColors.divider, height: 1),
            _buildDrawerItem(Icons.inbox, 'Principale', '25', isSelected: true),
            _buildDrawerItem(Icons.label_outlined, 'Promotions', '105 nouvelles', color: Colors.green),
            _buildDrawerItem(Icons.people_outline, 'Réseaux sociaux', '15 nouvelles', color: Colors.blue),
            const Divider(color: GmailDarkColors.divider),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Text(
                'TOUS LES LIBELLÉS',
                style: TextStyle(color: GmailDarkColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            _buildDrawerItem(Icons.star_border, 'Messages suivis', ''),
            _buildDrawerItem(Icons.access_time, 'En attente', ''),
            _buildDrawerItem(Icons.send_outlined, 'Envoyés', ''),
            _buildDrawerItem(Icons.insert_drive_file_outlined, 'Brouillons', '2'),
            _buildDrawerItem(Icons.mail_outline, 'Tous les messages', ''),
            _buildDrawerItem(Icons.report_gmailerrorred_outlined, 'Spam', '10'),
            _buildDrawerItem(Icons.delete_outline, 'Corbeille', ''),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: GmailDarkColors.surface,
        foregroundColor: GmailDarkColors.textPrimary,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
              tooltip: 'Menu',
            );
          },
        ),
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: GmailDarkColors.card,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: const [
              SizedBox(width: 12),
              Icon(Icons.search, color: GmailDarkColors.textSecondary),
              SizedBox(width: 12),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher dans les messages',
                    hintStyle: TextStyle(
                      color: GmailDarkColors.textSecondary,
                      fontSize: 16,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0, left: 8.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: GmailDarkColors.blue,
              child: const Text(
                'N',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _selectedIndex == 0 
      ? Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'PRINCIPALE',
              style: TextStyle(
                color: GmailDarkColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: dummyMessages.length,
              itemBuilder: (context, index) {
                final message = dummyMessages[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  leading: CircleAvatar(
                    backgroundColor: message.avatarColor,
                    child: Text(
                      message.sender[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          message.sender,
                          style: TextStyle(
                            color: GmailDarkColors.textPrimary,
                            fontWeight: message.isRead ? FontWeight.normal : FontWeight.bold,
                            fontSize: 16,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        message.time,
                        style: TextStyle(
                          color: message.isRead ? GmailDarkColors.textSecondary : GmailDarkColors.blue,
                          fontSize: 12,
                          fontWeight: message.isRead ? FontWeight.normal : FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              message.subject,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: GmailDarkColors.textPrimary,
                                fontWeight: message.isRead ? FontWeight.normal : FontWeight.bold,
                              ),
                            ),
                            Text(
                              message.snippet,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: GmailDarkColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          message.isStarred ? Icons.star : Icons.star_border,
                          color: message.isStarred ? Colors.amber : GmailDarkColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      )
      : const Center(
          child: Text(
            'Réunions Meet',
            style: TextStyle(color: GmailDarkColors.textPrimary, fontSize: 18),
          ),
        ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: GmailDarkColors.surface,
        selectedItemColor: GmailDarkColors.primary,
        unselectedItemColor: GmailDarkColors.textSecondary,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.mail_outline),
            activeIcon: Icon(Icons.mail),
            label: 'Messages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.videocam_outlined),
            activeIcon: Icon(Icons.videocam),
            label: 'Meet',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0 ? FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: GmailDarkColors.surface,
        icon: const Icon(Icons.edit, color: GmailDarkColors.primary),
        label: const Text(
          'Nouveau message',
          style: TextStyle(
            color: GmailDarkColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ) : null,
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, String count, {bool isSelected = false, Color? color}) {
    return Container(
      margin: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? GmailDarkColors.selected : Colors.transparent,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? GmailDarkColors.primary : (color ?? GmailDarkColors.textSecondary)),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? GmailDarkColors.primary : GmailDarkColors.textPrimary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: Text(
          count,
          style: TextStyle(
            color: isSelected ? GmailDarkColors.primary : GmailDarkColors.textSecondary,
            fontSize: 12,
          ),
        ),
        onTap: () {},
        dense: true,
      ),
    );
  }
}