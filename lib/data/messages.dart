import 'package:flutter/material.dart';

class Message {
  final String sender;
  final String subject;
  final String snippet;
  final String time;
  final bool isRead;
  final bool isStarred;
  final Color avatarColor;

  Message({
    required this.sender,
    required this.subject,
    required this.snippet,
    required this.time,
    this.isRead = false,
    this.isStarred = false,
    required this.avatarColor,
  });
}

final List<Message> dummyMessages = [
  Message(sender: 'Mbene', subject: 'Demande d\'autorisation', snippet: 'Bonjour, voici la demande d\'autorisation pour la semaine prochaine', time: '23:45', avatarColor: Colors.pinkAccent, isRead: false),
  Message
    (
    sender: 'Abdou Aziz Diop',
    subject: 'Demande d\'asence',
    snippet: 'Bonjour, voici la demande d\'asence pour la semaine prochaine afin de passer ma lune de miel',
    time: '13:45',
    avatarColor: Colors.orange,
    isRead: false,
  ),
  Message(
    sender: 'Google Cloud',
    subject: 'Bienvenue sur Google Cloud Platform',
    snippet: 'Merci d\'avoir choisi Google Cloud pour vos projets...',
    time: '10:45',
    avatarColor: Colors.blue,
    isRead: false,
  ),
  Message(
    sender: 'GitHub',
    subject: '[GitHub] A security advisory has been published',
    snippet: 'A security advisory has been published for a repository you follow...',
    time: '09:30',
    avatarColor: Colors.black,
    isRead: true,
  ),
  Message(
    sender: 'LinkedIn',
    subject: 'Nouvelles offres d\'emploi pour vous',
    snippet: 'Découvrez les dernières opportunités correspondant à votre profil...',
    time: 'Hier',
    avatarColor: Colors.blueAccent,
    isRead: true,
  ),
  Message(
    sender: 'Medium',
    subject: 'The Daily Edition',
    snippet: 'Top stories for you: How to build a Gmail UI in Flutter...',
    time: 'Hier',
    avatarColor: Colors.green,
    isRead: false,
  ),
  Message(
    sender: 'Netflix',
    subject: 'Nouveautés sur Netflix',
    snippet: 'Regardez les derniers films et séries ajoutés cette semaine...',
    time: '2 oct.',
    avatarColor: Colors.red,
    isRead: true,
  ),
  Message(
    sender: 'Slack',
    subject: 'Notifications de l\'espace de travail',
    snippet: 'Vous avez 5 nouveaux messages dans le canal #projet-flutter...',
    time: '1 oct.',
    avatarColor: Colors.purple,
    isRead: false,
  ),

];
