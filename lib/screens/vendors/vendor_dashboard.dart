import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:material_ui/material_ui.dart';
import 'vendor_drawer.dart';
import 'manage_menu.dart';

class VendorDashboard extends StatefulWidget {
  const VendorDashboard({super.key});

  @override
  State<VendorDashboard> createState() => _VendorDashboardState();
}

class _VendorDashboardState extends State<VendorDashboard> {
  bool isOpen = true;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isDesktop = width >= 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Everything Delivery service',
          style: TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),

      // Mobile pe Drawer, Desktop pe null
      drawer: isDesktop ? null : const VendorDrawer(),

      body: Row(
        children: [
          // Desktop pe Sidebar - Fixed width 250
          if (isDesktop)
            const SizedBox(
              width: 250,
              child: VendorDrawer(isPermanent: true),
            ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning, Vendor',
                      style: TextStyle(
                        fontSize: isDesktop ? 24 : 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Here's what's happening today",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 25),

                    // Cards - LayoutBuilder + Wrap
                    LayoutBuilder(
                      builder: (context, constraints) {
                        double cardWidth = constraints.maxWidth > 400
                            ? (constraints.maxWidth - 15) / 2
                            : constraints.maxWidth;

                        return Wrap(
                          spacing: 15,
                          runSpacing: 15,
                          children: [
                            Container(
                              width: cardWidth,
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Today's Orders"),
                                  SizedBox(height: 10),
                                  Text('28',
                                      style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('+12% from yesterday',
                                      style: TextStyle(
                                          color: Colors.green, fontSize: 12)),
                                ],
                              ),
                            ),
                            Container(
                              width: cardWidth,
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Today's Revenue"),
                                  SizedBox(height: 10),
                                  Text('Rs. 34.8k',
                                      style: TextStyle(
                                          fontSize: 25,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('8.4% this week',
                                      style: TextStyle(
                                          color: Colors.green, fontSize: 12)),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 25),

                    // Restaurant Status - Row + Expanded + Switch
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Restaurant Status',
                                  style: TextStyle(color: Colors.white70),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  isOpen
                                      ? 'Open and accepting orders'
                                      : 'Closed - Not accepting orders',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: isOpen,
                            activeThumbColor: Colors.white,
                            activeTrackColor: Colors.orange,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: Colors.grey,
                            onChanged: (value) {
                              setState(() {
                                isOpen = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: const [
                              Icon(Icons.receipt_long,
                                  color: Colors.orange, size: 35),
                              SizedBox(height: 8),
                              Text(
                                'Incoming Orders',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '4 need attention',
                                style: TextStyle(
                                    color: Colors.orange, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                  ManageMenu(),
                                  ),
                              );
                            } ,
                          
                                child: Column(
                            children: const [
                              Icon(Icons.restaurant_menu,
                                  color: Colors.orange, size: 35),
                              SizedBox(height: 8),
                              Text(
                                'Manage Menu',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '24 active items',
                                style: TextStyle(
                                    color: Colors.green, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        ),
                        Expanded(
                          child: Column(
                            children: const [
                              Icon(Icons.store,
                                  color: Colors.orange, size: 35),
                              SizedBox(height: 8),
                              Text(
                                'Restaurant Profile',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Recent Orders',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    const ListTile(
                      leading: Icon(Icons.receipt, color: Colors.orange),
                      title: Text('#2048'),
                      subtitle: Text('Pizza Order'),
                      trailing: Text('Preparing'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.receipt, color: Colors.orange),
                      title: Text('#2047'),
                      subtitle: Text('Burger Order'),
                      trailing: Text('Pending'),
                    ),
                    const ListTile(
                      leading: Icon(Icons.receipt, color: Colors.orange),
                      title: Text('#2046'),
                      subtitle: Text('Sandwich Order'),
                      trailing: Text('Completed'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}