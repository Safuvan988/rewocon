import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TransportStatusScreen(),
  ));
}

class TransportStatusScreen extends StatelessWidget {
  final Color customGreen = const Color(0xFF557669);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 100,
                  ),
                  const SizedBox(height: 5),
                  Text('Rewo Store',
                      style: GoogleFonts.poppins(color: Colors.black)),
                  const SizedBox(height: 8),
                  Text(
                    'Transport Status',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Order Info Rows
            Column(
              children: [
                buildInfoRow("Order ID", "4563564"),
                const SizedBox(height: 8),
                buildInfoRow("Scheduled time", "1:30 pm"),
                const SizedBox(height: 8),
                buildInfoRow("Date", "1/04/2025"),
              ],
            ),
            const SizedBox(height: 16),

            // Call Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add_call, color: Colors.grey[300]),
                    label: const Text("Call Supplier",
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: customGreen,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add_call, color: Colors.grey[300]),
                    label: const Text("Call Buyer",
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: customGreen,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Product Details
            buildInfoCard(
              title: "Product Details",
              children: [
                buildKeyValueRow("Total Load", "8,000 kg"),
                buildKeyValueRow("Material", "Stone (12mm)"),
                buildKeyValueRow("Pickup Location", "Warehouse A, Kochi"),
                buildKeyValueRow("Drop off Location", "Site C, Kochi"),
              ],
            ),

            // Buyer Details
            buildInfoCard(
              title: "Buyer Details",
              children: [
                buildKeyValueRow("Name", "Jon Welson"),
                buildKeyValueRow("Contact", "+91 86354021"),
              ],
            ),

            // Pricing Details
            buildInfoCard(
              title: "Pricing Details",
              children: [
                buildKeyValueRow("Total Loads", "8,000 kg"),
                buildKeyValueRow("Current Load", "8,000 kg"),
                buildKeyValueRow("Total km", "10 km"),
                buildKeyValueRow("Price per km", "₹ 50"),
                const Divider(),
                buildKeyValueRow(
                  "Total",
                  "₹ 500",
                  isBold: true,
                  valueColor: customGreen,
                  keyColor: customGreen,
                ),

              ],
            ),

            const SizedBox(height: 20),

            // Pickup Confirm Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: customGreen,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  "Pickup Confirm",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFD9D9D9),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFD9D9D9),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildKeyValueRow(String key, String value,
      {bool isBold = false, Color? keyColor, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              key,
              style: GoogleFonts.poppins(
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                color: keyColor,
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }


  Widget buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: customGreen, width: 1.5),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}
