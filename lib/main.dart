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
      home: NotificationScreens(),
    );
  }
}

class NotificationScreens extends StatelessWidget {
  const NotificationScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cards = [
      {
        'tag': 'PUSH NOTIFICATION',
        'title': 'Notification - All Users',
        'description':
            'Critical system update alert targeted at the entire user base for compliance requirements.',
        'date': 'Last Sent: July 28, 2022',
        'tagColor': const Color(0xffd7ebf7),
      },
      {
        'tag': 'EMAIL NOTIFICATION',
        'title': 'Security Alert - Admins',
        'description':
            'Important security alert sent to all administrators regarding access policy changes.',
        'date': 'Last Sent: August 2, 2022',
        'tagColor': const Color(0xffdcefd2),
      },
      {
        'tag': 'SMS NOTIFICATION',
        'title': 'Maintenance Notice',
        'description':
            'Scheduled maintenance notification sent to users for system downtime.',
        'date': 'Last Sent: July 25, 2022',
        'tagColor': const Color(0xfff6edc7),
      },
      {
        'tag': 'APP NOTIFICATION',
        'title': 'Feature Update - Users',
        'description':
            'Announcement of new features released in the latest platform update.',
        'date': 'Last Sent: July 30, 2022',
        'tagColor': const Color(0xffd8ebf9),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      appBar: AppBar(
        backgroundColor: const Color(0xffFFE5E5),
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 20,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              final bool isMobile = width < 600;
              final bool isTablet = width >= 600 && width < 1000;

              int crossAxisCount = 2;

              if (isTablet) {
                crossAxisCount = 3;
              } else if (width >= 1000) {
                crossAxisCount = 4;
              }

              return GridView.builder(
                padding: const EdgeInsets.all(10),

                itemCount: cards.length,

                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,

                  /// CARD SIZE KORACHCHEN
                  mainAxisExtent: isMobile ? 280 : 340,
                ),

                itemBuilder: (context, index) {
                  final item = cards[index];

                  return Card(
                    margin: EdgeInsets.zero,
                    elevation: 3,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(
                        color: Color(0xffd9d9d9),
                      ),
                    ),

                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),

                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(12),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            /// TAG
                            Container(
                              width: double.infinity,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),

                              decoration: BoxDecoration(
                                color: item['tagColor'],
                                borderRadius: BorderRadius.circular(10),
                              ),

                              child: Text(
                                item['tag'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                  height: 1.3,
                                  color: Color(0xff3f4d5a),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// TITLE
                            Text(
                              item['title'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// DESCRIPTION
                            Flexible(
                              child: Text(
                                item['description'],
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontSize: 11,
                                  height: 1.4,
                                  color: Color(0xff4d4d4d),
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// DATE
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time,
                                  size: 14,
                                  color: Color(0xffb08174),
                                ),

                                const SizedBox(width: 5),

                                Expanded(
                                  child: Text(
                                    item['date'],
                                    overflow: TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Color(0xffb08174),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            /// SPACE KORACHCHEN
                            const SizedBox(height: 28),

                            /// ACTIONS
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,

                              children: [
                                buildActionIcon(
                                  Icons.delete_outline,
                                  const Color(0xffFFE5E5),
                                  Colors.red,
                                ),

                                buildActionIcon(
                                  Icons.edit_outlined,
                                  const Color(0xffFFE5E5),
                                  Colors.red,
                                ),

                                buildActionIcon(
                                  Icons.copy_outlined,
                                  const Color(0xffFFE5E5),
                                  Colors.red,
                                ),

                                buildActionIcon(
                                  Icons.open_in_full,
                                  const Color(0xffFFE5E5),
                                  Colors.red,
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            const Divider(height: 1),

                            /// BOTTOM SPACE KORACHCHEN
                            const SizedBox(height: 8),

                            /// BUTTON
                            Align(
                              alignment: Alignment.bottomRight,

                              child: SizedBox(
                                height: 34,

                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xffd60311),

                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),

                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8),
                                    ),
                                  ),

                                  onPressed: () {},

                                  icon: const Icon(
                                    Icons.arrow_forward,
                                    size: 13,
                                    color: Colors.white,
                                  ),

                                  label: const Text(
                                    "SEND",

                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildActionIcon(
    IconData icon,
    Color bgColor,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: bgColor,

        borderRadius: BorderRadius.circular(10),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Icon(
        icon,
        size: 12,
        color: iconColor,
      ),
    );
  }
}