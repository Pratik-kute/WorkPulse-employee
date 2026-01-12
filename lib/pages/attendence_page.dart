import 'package:flutter/material.dart';
import 'package:workpulse/routes/route_names.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  String checkInTime = "Not checked in";
  String checkOutTime = "Not checked out";

  // 0 = Check In, 1 = Check Out, 2 = Day Complete
  int attendanceState = 0;

  void handleButtonTap() {
    final now = TimeOfDay.now();

    setState(() {
      if (attendanceState == 0) {
        // Check In
        checkInTime = now.format(context);
        attendanceState = 1;
      } else if (attendanceState == 1) {
        // Check Out
        checkOutTime = now.format(context);
        attendanceState = 2;
      }
      // If state is 2 (Day Complete), do nothing on tap
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // -------------------- APP BAR --------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset("assets/images/logoimg.png", height: 32),
            const SizedBox(width: 8),
            const Text(
              "WorkPulse",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // -------------------- CURRENT TIME --------------------
            const Text(
              "Current Time",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 6),

            // Time Bold
            Text(
              TimeOfDay.now().format(context),
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            // Date
            Text(
              "Wednesday, November 26",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black.withOpacity(0.6),
              ),
            ),

            const SizedBox(height: 30),

            // -------------------- BIG ATTENDANCE BUTTON --------------------
            GestureDetector(
              onTap: attendanceState < 2 ? handleButtonTap : null,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  color: attendanceState == 0
                      ? const Color(0xFFB8E6F5) // Light blue for Check In
                      : attendanceState == 1
                      ? const Color(0xFF4A3A8F) // Dark purple for Check Out
                      : const Color(0xFF4CAF50), // Green for Day Complete
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (attendanceState == 0)
                        const Icon(
                          Icons.access_time,
                          size: 70,
                          color: Colors.black87,
                        )
                      else if (attendanceState == 1)
                        const Icon(
                          Icons.access_time,
                          size: 70,
                          color: Colors.white,
                        )
                      else
                        const Icon(Icons.check, size: 70, color: Colors.white),

                      const SizedBox(height: 10),

                      if (attendanceState == 0)
                        const Text(
                          "Check In",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        )
                      else if (attendanceState == 1)
                        const Text(
                          "Check Out",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        )
                      else
                        const Column(
                          children: [
                            Text(
                              "Day Complete",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Great work today! See you tomorrow",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // -------------------- CHECK IN CARD --------------------
            attendanceInfoTile(
              icon: Icons.access_time,
              title: "Check In Time",
              value: checkInTime,
              isHighlighted: attendanceState >= 1,
            ),

            const SizedBox(height: 12),

            // -------------------- CHECK OUT CARD --------------------
            attendanceInfoTile(
              icon: Icons.access_time_outlined,
              title: "Check Out Time",
              value: checkOutTime,
              isHighlighted: attendanceState == 2,
            ),

            const SizedBox(height: 12),

            // -------------------- LOCATION CARD --------------------
            attendanceInfoTile(
              icon: Icons.location_on_outlined,
              title: "Location",
              value: "Office Building A",
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),

      // -------------------- BOTTOM NAV BAR --------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF87CEEB),
        unselectedItemColor: Colors.black38,

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, homeRoute);
          }
          if (index == 1) {} // already here
          if (index == 3) Navigator.pushReplacementNamed(context, profileRoute);
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: "Attendance",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            label: "Reports",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  // -------------------- REUSABLE CARD WIDGET --------------------
  Widget attendanceInfoTile({
    required IconData icon,
    required String title,
    required String value,
    bool isHighlighted = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isHighlighted
            ? const Color(0xFF4A3A8F)
            : const Color(0xFF6B9DB0),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: Colors.white),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
