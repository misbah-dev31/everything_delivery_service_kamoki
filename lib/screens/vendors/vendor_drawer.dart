import 'package:material_ui/material_ui.dart';
import 'manage_menu.dart';

class VendorDrawer extends StatelessWidget {
  final bool isPermanent;
  const VendorDrawer({super.key, this.isPermanent = false});

  @override
  Widget build(BuildContext context) {
    Widget drawerContent = Container(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color.fromARGB(255, 28, 26, 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.store, color: Colors.white),
                ),
                SizedBox(height: 10),
                Text(
                  "Everything Delivery service",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "Vendor Panel",
                  style: TextStyle(color: Colors.orange, fontSize: 14),
                ),
              ],
            ),
          ),
           
            ListTile(
            leading: Icon(Icons.dashboard, color: Colors.orange),
            title: Text('Dashboard'),
          ),
            ListTile(
            leading: Icon(Icons.restaurant_menu,color: Colors.orange,),
            title: Text('Manage Menu'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                  ManageMenu(),
                 )
              );
            },
          ),
            ListTile(
            leading: Icon(Icons.receipt_long,color: Colors.orange,),
            title: Text('Manage Orders'),
          ),
            ListTile(
            leading: Icon(Icons.store,color: Colors.orange,),
            title: Text('Restaurant Profile'),
          ),
            ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Logout'),
          ),
        ],
      ),
    );

    
    if (isPermanent) {
      return drawerContent;
    } else {
      return Drawer(child: drawerContent);
    }
  }
}