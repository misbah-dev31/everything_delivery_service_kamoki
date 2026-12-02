import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:every_thing_dilevery/screens/authentication/login.dart';

class CustomerOnboarding extends StatelessWidget {
  const CustomerOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFAF6),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image + icon
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/images/onboarding1.jpg',
                        height: 450,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: -25,
                      left: 12,
                      child: Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: Icon(Icons.storefront, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50),
            
                // Dots + counter
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 6,
                          width: 26,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        SizedBox(width: 6),
                        CircleAvatar(radius: 3, backgroundColor: Colors.grey.shade300),
                        SizedBox(width: 6),
                        CircleAvatar(radius: 3, backgroundColor: Colors.grey.shade300),
                      ],
                    ),
                    Text('01 / 03', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 24),
            
                // Title
                Text(
                  'Choose your favorite restaurants',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 12),
            
                // Description
                Text(
                  'Explore local gems and popular kitchens, all in one place.',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                ),
                SizedBox(height: 28),
            
                // Continue button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Get.to(LoginScreen());
                    },
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}