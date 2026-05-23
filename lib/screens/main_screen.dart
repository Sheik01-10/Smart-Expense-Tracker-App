import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'analytics_screen.dart';
import 'scanner_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() =>
      _MainScreenState();
}

class _MainScreenState
    extends State<MainScreen> {

  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    AnalyticsScreen(),
    ScannerScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      body:
          screens[selectedIndex],

      bottomNavigationBar:
          BottomNavigationBar(
        currentIndex:
            selectedIndex,

        selectedItemColor:
            Colors.green,

        unselectedItemColor:
            Colors.grey,

        type:
            BottomNavigationBarType
                .fixed,

        onTap: (index) {
          setState(() {
            selectedIndex =
                index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon:
                Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.bar_chart),
            label:
                "Analytics",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.document_scanner,
            ),
            label:
                "Scanner",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.settings),
            label:
                "Settings",
          ),
        ],
      ),
    );
  }
}

class SettingsScreen
    extends StatelessWidget {

  const SettingsScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      backgroundColor:
          Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
            Colors.green,

        title: const Text(
          "Settings",
          style: TextStyle(
            color: Colors.white,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body:
          SingleChildScrollView(
        child: Column(
          children: [

            // Profile Card
            Container(
              margin:
                  const EdgeInsets
                      .all(20),

              padding:
                  const EdgeInsets
                      .all(20),

              decoration:
                  BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    Colors.green,
                    Colors.teal,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                        20),
              ),

              child: Row(
  children: [

    // Profile Icon
    Container(
      height: 70,
      width: 70,

      decoration:
          const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),

      child: const Icon(
        Icons.person,
        size: 40,
        color: Colors.green,
      ),
    ),

    const SizedBox(width: 15),

    // Text Section
    Expanded(
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        mainAxisSize:
            MainAxisSize.min,

        children: const [

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment:
                Alignment.centerLeft,

            child: Text(
              "Expense Tracker User",
              style: TextStyle(
                color:
                    Colors.white,
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          SizedBox(height: 6),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment:
                Alignment.centerLeft,

            child: Text(
              "Manage Expenses Easily",
              style: TextStyle(
                color:
                    Colors.white70,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    ),
  ],
),
            ),

            buildTile(
              icon:
                  Icons.info,
              title:
                  "About App",
              subtitle:
                  "Smart Expense Tracker",
            ),

            buildTile(
              icon: Icons
                  .picture_as_pdf,
              title:
                  "Export Reports",
              subtitle:
                  "PDF & Excel",
            ),

            buildTile(
              icon: Icons
                  .document_scanner,
              title:
                  "OCR Scanner",
              subtitle:
                  "Receipt Scanner",
            ),

            buildTile(
              icon:
                  Icons.security,
              title:
                  "Security",
              subtitle:
                  "Secure Local Storage",
            ),

            buildTile(
              icon: Icons
                  .system_update,
              title:
                  "Version",
              subtitle:
                  "v1.0.0",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {

    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 8,
      ),

      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                20),

        boxShadow: [
          BoxShadow(
            color:
                Colors.grey.shade200,
            blurRadius: 8,
          ),
        ],
      ),

      child: ListTile(
        leading:
            CircleAvatar(
          backgroundColor:
              Colors.green
                  .shade100,

          child: Icon(
            icon,
            color:
                Colors.green,
          ),
        ),

        title: Text(
          title,
          style:
              const TextStyle(
            fontWeight:
                FontWeight.bold,
          ),
        ),

        subtitle:
            Text(subtitle),

        trailing:
            const Icon(
          Icons
              .arrow_forward_ios,
          size: 18,
        ),
      ),
    );
  }
}