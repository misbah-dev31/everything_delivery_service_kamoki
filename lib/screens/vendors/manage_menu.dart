import 'package:material_ui/material_ui.dart';

class ManageMenu extends StatefulWidget {
  const ManageMenu({super.key});

  @override
  State<ManageMenu> createState() => _ManageMenuState();
}

class _ManageMenuState extends State<ManageMenu> {
  List<Map<String, dynamic>> menuItems = [
    {
      'name': 'Large Pizza',
      'price': '1800',
      'available': true,
    },
    {
      'name': 'Zinger Burger',
      'price': '650',
      'available': true,
    },
    {
      'name': 'Chicken Sandwich',
      'price': '500',
      'available': false,
    },
     {
      'name': 'Chicken Baryani',
      'price': '800',
      'available': true,
    },
    {
      'name': 'Matton karahi',
      'price': '2500',
      'available': true,
    },
    {
      'name': 'Chicken karahi',
      'price': '1000',
      'available': false,
    },
  ];

  void showAddItemDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Food Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Food Name',
                ),
              ),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                nameController.dispose();
                priceController.dispose();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    priceController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  menuItems.add({
                    'name': nameController.text.trim(),
                    'price': priceController.text.trim(),
                    'available': true,
                  });
                });

                Navigator.pop(context);
                nameController.dispose();
                priceController.dispose();
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }
                void showEditItemDialog(int index) {
                final nameController = TextEditingController(
                  text: menuItems[index]['name'],
                );

                final priceController = TextEditingController(
                  text: menuItems[index]['price'].toString(),
                );

                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Edit Food Item'),

                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: nameController,
                            decoration: const InputDecoration(
                              labelText: 'Food Name',
                            ),
                          ),

                          TextField(
                            controller: priceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Price',
                            ),
                          ),
                        ],
                      ),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            nameController.dispose();
                            priceController.dispose();
                          },
                          child: const Text('Cancel'),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            if (nameController.text.trim().isEmpty ||
                                priceController.text.trim().isEmpty) {
                              return;
                            }

                            setState(() {
                              menuItems[index]['name'] =
                                  nameController.text.trim();

                              menuItems[index]['price'] =
                                  priceController.text.trim();
                            });

                            Navigator.pop(context);
                            nameController.dispose();
                            priceController.dispose();
                          },
                          child: const Text('Save Changes'),
                        ),
                      ],
                    );
                  },
                );
              }

              @override
              Widget build(BuildContext context) {
                return Scaffold(
                  backgroundColor: Colors.white,

                  appBar: AppBar(
                    title: const Text('Manage Menu'),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),

                  floatingActionButton: FloatingActionButton(
                    onPressed: showAddItemDialog,
                    backgroundColor: Colors.orange,
                    child: const Icon(Icons.add, color: Colors.white),
                  ),

                  body: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        'Restaurant Menu',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Add and manage your food items',
                        style: TextStyle(color: Colors.grey),
                      ),

               const SizedBox(height: 20),

                         for (int i = 0; i < menuItems.length; i++)
                     Card(
                          color: Colors.grey.shade100,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(
                              menuItems[i]['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                              subtitle: Text(
                                  'Rs. ${menuItems[i]['price']}',
                              ),

                  trailing: Row(
                         mainAxisSize: MainAxisSize.min,
                      children: [
                     Switch(
                          value: menuItems[i]['available'],
                          activeThumbColor: Colors.orange,
                          onChanged: (value) {
                            setState(() {
                              menuItems[i]['available'] = value;
                            });
                          },
                      ),
                     IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            showEditItemDialog(i);
                          },
                        ),

                    IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.orange,
                      ),
                          onPressed: () {
                          setState(() {
                          menuItems.removeAt(i);
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}