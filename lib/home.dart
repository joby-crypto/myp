import 'package:flutter/material.dart';
import 'about.dart';
import 'contact.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Data",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Outer circle with border
              Container(
                padding: const EdgeInsets.all(5), // border thickness
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.blue, // border color
                    width: 4,           // border width
                  ),
                ),
                child: const CircleAvatar(
                  radius: 80,
                  backgroundImage: NetworkImage(
                    "https://picsum.photos/200", // replace with your image URL
                  ),
                  backgroundColor: Colors.transparent,
                ),
              ),

              const SizedBox(height: 40), // space below circle

              // About button
              ElevatedButton.icon(
                icon: const Icon(Icons.info),
                label: const Text("About"),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ScreenOne()),
                  );
                },
              ),

              const SizedBox(height: 12),

              // Contact button
              ElevatedButton.icon(
                icon: const Icon(Icons.contact_mail),
                label: const Text("Contact"),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ContactPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
