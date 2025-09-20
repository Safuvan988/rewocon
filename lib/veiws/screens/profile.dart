import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(TransporterApp());
}

const Color customGreen = Color(0xFF557669);
const Color customGreenLight = Color(0xFF7D998A);

class TransporterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TransporterProfileScreen(),
    );
  }
}

class CurvePainter extends CustomPainter {
  final Color color;

  CurvePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final path = Path();
    path.moveTo(0, 30);
    path.quadraticBezierTo(
      size.width / 2 + 100,
      -80,
      size.width,
      30,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class TransporterProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 150,
                    width: double.infinity,
                    child: Opacity(
                      opacity: 0.8,
                      child: Image.asset(
                        "assets/images/green-textile-texture.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 30,
                      child: CustomPaint(
                        painter: CurvePainter(color: Colors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage:
                            AssetImage('assets/images/green.jpeg'),
                          ),
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: customGreen,
                            child: Icon(Icons.edit,
                                color: Colors.white, size: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    ProfileSection(),
                    InfoCard(
                      title: "Transporter Details",
                      content:
                      "Name      : Bens George\n"
                          "Location  : Kochi\n"
                          "Contact   : 9985334744\n"
                          "Address   : vettupurakkal (H),\n"
                          "             kaduvakavala (P.O),\n"
                          "             656678",
                    ),


                    InfoCard(
                      title: "Bank Details",
                      content: "Acc No: 6737635256\nBank: SBI",
                      actions: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: (screenWidth - 112) / 2,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: Colors.white),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  foregroundColor: Colors.white,
                                  backgroundColor: customGreen,
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                ),
                                child: Text("Check Balance",
                                    style:
                                    GoogleFonts.poppins(fontSize: 12)),
                              ),
                            ),
                            SizedBox(
                              width: (screenWidth - 112) / 2,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: Colors.white),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  foregroundColor: Colors.white,
                                  backgroundColor: customGreen,
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                ),
                                child: Text("Withdrawal",
                                    style:
                                    GoogleFonts.poppins(fontSize: 12)),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    InfoCard(
                      title: "Vehicle Details",
                      content:
                      "Vehicle No: KL35X3223\nManufacturer: Tata\nModel: Tata 2518 Truck 2016\nLoad Capacity: 19,000 kg",
                    ),
                    DocumentGrid(),
                    MaterialToggleSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}

class ProfileSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink(); // Placeholder
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final List<Widget>? actions;

  InfoCard({required this.title, required this.content, this.actions});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: customGreen,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                SizedBox(height: 8),
                Text(content,
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.white)),
                if (actions != null) ...[
                  SizedBox(height: 8),
                  ...actions!,
                ],
              ],
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: IconButton(
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DocumentGrid extends StatelessWidget {
  final List<String> docs = [
    "RC",
    "Driving License",
    "Vehicle Front",
    "Vehicle Left",
    "Insurance",
    "Vehicle Video",
    "Vehicle Back",
    "Vehicle Right"
  ];

  @override
  Widget build(BuildContext context) {
    int crossAxisCount = MediaQuery.of(context).size.width > 600 ? 4 : 3;
    return Card(
      color: customGreen,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Documents",
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: IconButton(
                            icon:
                            Icon(Icons.add_a_photo, color: Colors.white),
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          docs[index],
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: Colors.white),
                        ),
                      ],
                    );
                  },
                )
              ],
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: IconButton(
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () {},
              ),
            )
          ],
        ),
      ),
    );
  }
}

class MaterialToggleSection extends StatelessWidget {
  final List<Map<String, dynamic>> materials = [
    {
      'label': 'Sand',
      'image': 'assets/images/sand.jpg',
      'subItems': ['m-sand', 'g-sand'],
    },
    {
      'label': 'Stone',
      'image': 'assets/images/stone.jpg',
      'subItems': ['6mm', '12mm', '20mm', '40mm'],
    },
    {
      'label': 'Cement',
      'image': 'assets/images/cement.jpeg',
      'subItems': ['Acc Cement'],
    },
    {
      'label': 'Bricks',
      'image': 'assets/images/bricks.jpg',
      'subItems': ['Solid', 'AAC', 'Red'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    double itemWidth = MediaQuery.of(context).size.width * 0.35;
    int crossAxisCount = MediaQuery.of(context).size.width > 600 ? 3 : 2;

    return Card(
      color: customGreen,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Available Toggle",
                  style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: materials.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 2, // less wide, more height room
                  ),
                  itemBuilder: (context, index) {
                    final material = materials[index];
                    return Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              material['image'],
                              width: itemWidth * 0.4,
                              height: itemWidth * 0.4,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  material['label'],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Flexible(
                                  child: SingleChildScrollView(
                                    physics: NeverScrollableScrollPhysics(),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: material['subItems']
                                          .map<Widget>((item) => Text(
                                        item,
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ))
                                          .toList(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
            Positioned(
              bottom: 8,
              right: 8,
              child: IconButton(
                icon: Icon(Icons.edit, color: Colors.white),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class BottomNavBar extends StatelessWidget {
  final Color customGreen = Color(0xFF557669);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: customGreen,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      type: BottomNavigationBarType.fixed,
      currentIndex: 3,
      onTap: (index) {},
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Orders"),
        BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Earnings"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
