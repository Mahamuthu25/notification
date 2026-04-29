import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotificationScreen(),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDEDED),

      appBar: AppBar(
        backgroundColor: const Color(0xFF3F4F55),
        elevation: 0,
        leading: const Icon(Icons.menu),
        title: const Text("Notifications"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.person),
            ),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,

          /// 🔥 முக்கிய fix
          childAspectRatio: 0.95,

          crossAxisSpacing: 14,
          mainAxisSpacing: 14,

          children: const [
            CustomCard(
              title: "PUSHNOTIFICATION",
              subtitle: "Notification",
              subUser: "All Users",
              time: "Last Sent: July 28, 2022 12:12 pm",
              icon: Icons.notifications_outlined,
               buttonText: "Send Now",
            ),
            CustomCard(
              title: "MAIL",
              subtitle: "Data Message",
              subUser: "Single User",
              time: "Last Sent: July 28, 2022 11:55 am",
              icon: Icons.mail_outline,
               buttonText: "Send Now",
            ),
            CustomCard(
              title: "ANNOUNCEMENT",
              subtitle: "Title",
              subUser: "",
              time: "Last Sent: July 28, 2022 7:47 am",
              icon: Icons.campaign_outlined,
               buttonText: "Send Now",
            ),
            CustomCard(
              title: "UPCOMING",
              subtitle: "Selected Batches",
              subUser: "Scheduled",
              time: "Scheduled: Aug 15, 2022",
              icon: Icons.calendar_today_outlined,
               buttonText: "Send Now"
            ),
          ],
        ),
      ),

    );
  }
}

class CustomCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String subUser;
  final String time;
  final IconData icon;
  final String buttonText;

  const CustomCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.subUser,
    required this.time,
    required this.icon,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: const Border(
          top: BorderSide(color: Colors.red, width: 2),
          left:BorderSide(color: Colors.red,width: 7),
          right: BorderSide(color: Colors.red,width: 2),
          bottom: BorderSide(color: Colors.red,width: 7),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.red.withOpacity(0.1),
                child: Icon(icon,color: const Color.fromARGB(255, 249, 142, 134), size: 18),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis, // 🔥 overflow fix
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            subtitle,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),

          if (subUser.isNotEmpty)
            Text(
              subUser,
              style: const TextStyle(color: Colors.black54),
            ),

          const SizedBox(height: 4),

          Text(
            time,
          
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black45,
              fontStyle: FontStyle.italic,
            ),
          ),

          const Spacer(),

          /// BUTTON ROW
          Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    /// 🔼 TOP ROW (4 ICONS - slightly above)
    Row(
      children: [
        _iconBtn(Icons.delete),
        _iconBtn(Icons.edit),
        _iconBtn(Icons.copy),
        _iconBtn(Icons.expand),
      ],
    ),

    const SizedBox(height: 20),

    /// 🔽 BOTTOM ROW (SEND BUTTON - same position)
    Row(
  children: [
    /// 🔹 LEFT SIDE TEXT
    Expanded(
      child: Text(
        buttonText, // 👈 dynamic text
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    ),

    /// 🔹 RIGHT SIDE ICON
    CircleAvatar(
      radius: 16,
      backgroundColor: Colors.grey,
      child: const Icon(Icons.send, color: Colors.red, size: 16),
    ),
  ],
)
  ],
)
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.red.withOpacity(0.08),
      ),
      child: Icon(icon, color: const Color.fromARGB(255, 249, 142, 134), size: 16),
    );
  }
}