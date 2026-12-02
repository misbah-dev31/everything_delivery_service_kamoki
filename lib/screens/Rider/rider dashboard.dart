import 'package:material_ui/material_ui.dart';

class RiderDashboard extends StatefulWidget {
  const RiderDashboard({super.key});

  @override
  State<RiderDashboard> createState() => _RiderDashboardState();
}

class _RiderDashboardState extends State<RiderDashboard> {

  bool isOnline = true;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.white,

        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // RIDER MODULE
                Text(
                  "RIDER MODULE",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                SizedBox(height: 5),

                // DASHBOARD TITLE
                Text(
                  "Rider Dashboard",
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 25),

                // GREETING
                Row(
                  children: [

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Ready to deliver?",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Hi, James",
                          style: TextStyle(
                            fontSize: 23,
                            color: Colors.black,
                          ),
                        ),

                      ],
                    ),

                    Spacer(),

                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade200,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Icon(
                        Icons.notifications_outlined,
                        size: 24,
                        color: Colors.black,
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 15),

                // RIDER WORKSPACE
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Text(
                    "RIDER WORKSPACE",
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // ONLINE STATUS
                Container(
                  padding: EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.grey.shade200,
                    ),
                  ),

                  child: Row(
                    children: [

                      Icon(
                        Icons.circle,
                        color: isOnline
                            ? Colors.green
                            : Colors.grey,
                        size: 10,
                      ),

                      SizedBox(width: 10),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            isOnline
                                ? "You're online"
                                : "You're offline",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            isOnline
                                ? "Receiving order requests"
                                : "Not receiving order requests",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                            ),
                          ),

                        ],
                      ),

                      Spacer(),

                      Switch(
                        value: isOnline,

                        onChanged: (value) {
                          setState(() {
                            isOnline = value;
                          });
                        },

                        activeColor: Colors.white,
                        activeTrackColor: Colors.green,
                      ),

                    ],
                  ),
                ),

                SizedBox(height: 15),

                // EARNINGS CARD
                Container(
                  width: double.infinity,
                  height: 115,

                  padding: EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    children: [

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Today's earnings",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "\$86.40",
                            style: TextStyle(
                              fontSize: 27,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "+18% vs yesterday",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.green,
                            ),
                          ),

                        ],
                      ),

                      Spacer(),

                      // DELIVERY CIRCLE
                      Container(
                        height: 65,
                        width: 65,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.orange,
                            width: 3,
                          ),
                        ),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text(
                              "8",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "deliveries",
                              style: TextStyle(
                                fontSize: 8,
                                color: Colors.white,
                              ),
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                SizedBox(height: 12),

                // COMPLETED AND ONLINE TIME
                Row(
                  children: [

                    // COMPLETED CARD
                    Expanded(
                      child: Container(
                        height: 105,
                        padding: EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.grey.shade200,
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Icon(
                              Icons.check_circle_outline,
                              color: Colors.blue,
                              size: 22,
                            ),

                            SizedBox(height: 8),

                            Text(
                              "Completed",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),

                            SizedBox(height: 3),

                            Text(
                              "8",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 10),

                    // ONLINE TIME CARD
                    Expanded(
                      child: Container(
                        height: 105,
                        padding: EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.grey.shade200,
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Icon(
                              Icons.access_time,
                              color: Colors.orange,
                              size: 22,
                            ),

                            SizedBox(height: 8),

                            Text(
                              "Online time",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),

                            SizedBox(height: 3),

                            Text(
                              "5h 24m",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 20),

                // AVAILABLE NEAR YOU
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      "Available near you",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "View all →",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.orange,
                      ),
                    ),

                  ],
                ),

                SizedBox(height: 12),

                // ORDER CARD
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.grey.shade200,
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // RESTAURANT INFORMATION
                      Row(
                        children: [

                          Container(
                            padding: EdgeInsets.all(10),

                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.orange,
                              size: 20,
                            ),
                          ),

                          SizedBox(width: 10),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                "Fire & Dough",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 3),

                              Text(
                                "1.2 km from you",
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.grey,
                                ),
                              ),

                            ],
                          ),

                          Spacer(),

                          Text(
                            "\$8.40",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: 20),

                      // PICKUP
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Icon(
                            Icons.circle,
                            color: Colors.orange,
                            size: 10,
                          ),

                          SizedBox(width: 10),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                "PICKUP",
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.grey,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                "42 Mercer Street",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            ],
                          ),

                        ],
                      ),

                      SizedBox(height: 15),

                      // DELIVERY
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Icon(
                            Icons.circle,
                            color: Colors.black,
                            size: 10,
                          ),

                          SizedBox(width: 10),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                "DELIVERY",
                                style: TextStyle(
                                  fontSize: 9,
                                  color: Colors.grey,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                "52 Riverside Avenue",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            ],
                          ),

                        ],
                      ),

                      SizedBox(height: 20),

                      Divider(
                        color: Colors.grey.shade200,
                      ),

                      SizedBox(height: 5),

                      // DISTANCE AND TIME
                      Row(
                        children: [

                          Icon(
                            Icons.navigation_outlined,
                            size: 15,
                            color: Colors.grey,
                          ),

                          SizedBox(width: 5),

                          Text(
                            "3.8 km",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),

                          SizedBox(width: 20),

                          Icon(
                            Icons.access_time,
                            size: 15,
                            color: Colors.grey,
                          ),

                          SizedBox(width: 5),

                          Text(
                            "~24 min",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),

                        ],
                      ),

                    ],
                  ),
                ),

                SizedBox(height: 20),

              ],
            ),
          ),
        ),

        // BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,

          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },

          type: BottomNavigationBarType.fixed,

          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,

          selectedFontSize: 10,
          unselectedFontSize: 10,

          items: [

            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Dashboard",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.navigation_outlined),
              label: "Orders",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: "Earnings",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profile",
            ),

          ],
        ),

      ),
    );
  }
}