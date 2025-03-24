import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

// 🔹 Home Screen with Sidebar Navigation
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget _currentScreen = Center(
    child: Text(
      "Welcome to the Dashboard",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  );

  void _setScreen(Widget screen) {
    setState(() {
      _currentScreen = screen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.teal,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Row(
                children: [
                  Icon(Icons.dashboard, size: 30, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    'Dashboard',
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.branding_watermark),
              title: Text('Brand Management'),
              onTap: () {
                _setScreen(BrandManagementScreen());
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.category),
              title: Text('Product Type'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.widgets),
              title: Text('Category'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.build),
              title: Text('Service Type'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.miscellaneous_services),
              title: Text('Extra Service'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.attach_money),
              title: Text('Tax'),
              onTap: () {},
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Parts Management'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.business),
              title: Text('Rental Management'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.assignment_return),
              title: Text('Rental Return'),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.error, color: Colors.red),
              title: Text('Defective Returns'),
              trailing: CircleAvatar(radius: 10, child: Text('0', style: TextStyle(fontSize: 12))),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.request_page, color: Colors.red),
              title: Text('Parts Requests'),
              trailing: CircleAvatar(radius: 10, child: Text('0', style: TextStyle(fontSize: 12))),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.transfer_within_a_station, color: Colors.red),
              title: Text('Order Transfer Requests'),
              trailing: CircleAvatar(radius: 10, child: Text('0', style: TextStyle(fontSize: 12))),
              onTap: () {},
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Location Details'),
              onTap: () {},
            ),
          ],
        ),
      ),

      body: _currentScreen,
    );
  }
}

// 🔹 Brand Management Screen
class BrandManagementScreen extends StatefulWidget {
  @override
  _BrandManagementScreenState createState() => _BrandManagementScreenState();
}

class _BrandManagementScreenState extends State<BrandManagementScreen> {
  List<Map<String, dynamic>> brands = [
    {
      "logo": "assets/images/download_1.png",
      "name": "IFB",
      "description": "IFB service center",
      "createdDate": "14-03-2025 03:23:17 PM",
      "status": true,
    },
    {
      "logo": "assets/images/samsung-company-logo-south-korean-260nw-2394493913.webp",
      "name": "Samsung",
      "description": "Samsung service center",
      "createdDate": "14-03-2025 03:23:09 PM",
      "status": true,
    },
    {
      "logo": "assets/images/images.png",
      "name": "LG",
      "description": "LG service center",
      "createdDate": "14-03-2025 03:22:59 PM",
      "status": true,
    },
  ];

  void _deleteBrand(int index) {
    setState(() {
      brands.removeAt(index);
    });
  }

  void _addNewBrand(String name, String description) {
    setState(() {
      brands.add({
        "logo": "assets/images/default.png",
        "name": name,
        "description": description,
        "createdDate": DateTime.now().toString(),
        "status": true,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Brand Management"),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
              onPressed: () => _showAddBrandDialog(),
              icon: Icon(Icons.add),
              label: Text("Add New Brand"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: _buildTable(),
        ),
      ),
    );
  }

  Widget _buildTable() {
    return Column(
      children: [
        Row(
          children: [
            ElevatedButton(child: Row(
              children: [
                Icon(Icons.table_chart),
                Text('Export to Excel'),
              ],
            ), onPressed: () {}),
            ElevatedButton(child: Row(
              children: [
                Icon(Icons.insert_drive_file),
                Text("Export to CSV"),
              ],
            ), onPressed: () {}),
            ElevatedButton(child: Row(
              children: [
                Icon(Icons.print),
                Text("Print"),
              ],
            ), onPressed: () {}),
            ElevatedButton(child: Row(
              children: [
                Icon(Icons.picture_as_pdf),
                Text("PDF"),
              ],
            ), onPressed: () {}),
            ElevatedButton(child: Row(
              children: [
                Icon(Icons.copy),
                Text("Copy"),
              ],
            ), onPressed: () {}),
          ],
        ),
        SizedBox(height:15,),
        Table(
          border: TableBorder.all(color: Colors.grey),
          columnWidths: const {
            0: FixedColumnWidth(80),  // Logo
            1: FixedColumnWidth(150), // Brand Name
            2: FixedColumnWidth(250), // Description
            3: FixedColumnWidth(200), // Created Date
            4: FixedColumnWidth(100), // Status
            5: FixedColumnWidth(120), // Actions
          },
          children: [
            _buildTableHeader(),
            ...brands.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> brand = entry.value;
              return _buildTableRow(index, brand);
            }).toList(),
          ],
        ),
      ],
    );
  }

  TableRow _buildTableHeader() {
    return TableRow(
      decoration: BoxDecoration(color: Colors.teal[100]),
      children: const [
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Logo", style: TextStyle(fontWeight: FontWeight.bold)))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Brand Name", style: TextStyle(fontWeight: FontWeight.bold)))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Description", style: TextStyle(fontWeight: FontWeight.bold)))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Created Date", style: TextStyle(fontWeight: FontWeight.bold)))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Status", style: TextStyle(fontWeight: FontWeight.bold)))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("Actions", style: TextStyle(fontWeight: FontWeight.bold)))),
      ],
    );
  }

  TableRow _buildTableRow(int index, Map<String, dynamic> brand) {
    return TableRow(
      children: [
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Image.asset(brand["logo"], width: 50))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(brand["name"]))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(brand["description"]))),
        TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text(brand["createdDate"]))),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Switch(value: brand["status"], onChanged: (value) {}),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteBrand(index),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showAddBrandDialog() {
    TextEditingController nameController = TextEditingController();
    TextEditingController descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Add New Brand"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: InputDecoration(labelText: "Brand Name")),
              TextField(controller: descriptionController, decoration: InputDecoration(labelText: "Description")),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text("Cancel")),
            ElevatedButton(onPressed: () {
              _addNewBrand(nameController.text, descriptionController.text);
              Navigator.of(context).pop();
            }, child: Text("Add")),
          ],
        );
      },
    );
  }
}
