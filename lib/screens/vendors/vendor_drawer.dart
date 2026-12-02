import 'package:material_ui/material_ui.dart';

class VendorDrawer extends StatelessWidget {
  const VendorDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,

      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF302D2E),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Color(0xFFF5822A),
                  child: Icon(
                    Icons.restaurant,
                    color: Colors.white,
                    size: 30,
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  'Everything Delivery service',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  'Vendor Panel',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.dashboard, color: Colors.orange),
            title: const Text('Dashboard'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

         ListTile(
           leading: Icon(Icons.receipt_long, color: Colors.orange),
           title: Text('Manage Orders'),
           onTap: () {
    //         Navigator.push(
    //         context,
    //         MaterialPageRoute(
    //         builder: (context) => ManageOrders(),
    //        ),
    // );
  },
),

          ListTile(
            leading: const Icon(Icons.restaurant_menu, color: Colors.orange),
            title: const Text('Manage Menu'),
            onTap: () {
          //     Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //   builder: (context) => ManageMenu(),
          //  ),
          // ); 
            },
          ),

          ListTile(
            leading: const Icon(Icons.store, color: Colors.orange),
            title: const Text('Restaurant Profile'),
            onTap: () {
          //   Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //   builder: (context) => RestaurantProfile(),
          //  ),
          // );   
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.analytics, color: Colors.orange),
            title: const Text('Sales Analytics'),
            onTap: () {
             
            },
          ),
            ListTile(
            leading: const Icon(Icons.history, color: Colors.orange),
            title: const Text('Order History'),
            onTap: () {
             
            },
          ),
            ListTile(
            leading: const Icon(Icons.person_2_outlined, color: Colors.orange),
            title: const Text('Profile'),
            onTap: () {
             
            },
          ),
            ListTile(
            leading: const Icon(Icons.settings, color: Colors.orange),
            title: const Text('Settings'),
            onTap: () {
             
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.deepOrange),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}