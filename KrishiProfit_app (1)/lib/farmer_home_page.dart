import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../widgets/scheme_carousel.dart';
import '../data/schemes.dart';
import 'login_page.dart';

class FarmerHomePage extends StatefulWidget {
  final String farmerName;
  const FarmerHomePage({super.key, required this.farmerName});

  @override
  _FarmerHomePageState createState() => _FarmerHomePageState();
}

class _FarmerHomePageState extends State<FarmerHomePage>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  XFile? _image; // ✅ Using XFile (works on mobile + web)
  final TextEditingController _descController = TextEditingController();

  final TextEditingController _searchController = TextEditingController();
  final PageController _pageController = PageController();

  // Buyers list
  final List<Map<String, String>> buyers = [
    {
      'name': 'BiofuelCircle',
      'location': 'biofuelcircle.com',
      'contact': 'contact@biofuelcircle.com',
    },
    {
      'name': 'Buyofuel',
      'location': 'buyofuel.com',
      'contact': 'contact@buyofuel.com',
    },
    {
      'name': 'Safal Agro India',
      'location': 'safalagroindia.com',
      'contact': 'contact@safalagroindia.com',
    },
    {
      'name': 'NTPC Limited',
      'location': 'Biomass for power generation',
      'contact': 'contact@ntpclimited.com',
    },
  ];

  void _onNavTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(index,
        duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = pickedFile;
      });
    }
  }

  List<Widget> _pages() => [
        _homeScreen(),
        _buyersScreen(),
        _filterScreen(),
        _transactionsScreen(),
        _notificationsScreen(),
        _profileScreen(),
      ];

  Widget _homeScreen() {
    final schemeList = [
      Scheme(
        title: "PM-Kisan",
        description: "Financial support for farmers",
        url: "https://pmkisan.gov.in/",
      ),
      Scheme(
        title: "Crop Insurance",
        description: "Protect your crops from losses",
        url: "https://www.agricultureinsurance.gov.in/",
      ),
      Scheme(
        title: "Soil Health",
        description: "Get soil testing and advice",
        url: "https://soilhealth.dac.gov.in/",
      ),
      Scheme(
        title: "Organic Farming",
        description: "Learn organic farming techniques",
        url: "https://www.indianspices.com/organic-farming",
      ),
      Scheme(
        title: "Solar Pump Yojana",
        description: "Subsidy for solar-powered water pumps",
        url: "https://mnre.gov.in/",
      ),
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            const SizedBox(height: 15),
            _buildSearchBar(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SchemeCarousel(schemes: schemeList),
            ),
            const SizedBox(height: 20),
            _buildUploadSection(),
            const SizedBox(height: 20),
            _missionSection(),
          ],
        ),
      ),
    );
  }

  Widget _missionSection() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepOrange.shade700,
            Colors.deepPurple.shade700,
            Colors.blue.shade700
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 8,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: const [
          Text(
            "🌱 Our Mission",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Reduce agricultural waste, connect farmers with buyers, "
            "and promote sustainable practices to create profit "
            "and green energy solutions.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Icon(Icons.eco, size: 50, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: "Search Waste Type (कचरा खोजें)",
          prefixIcon: const Icon(Icons.search, color: Colors.green),
          filled: true,
          fillColor: Colors.green.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadSection() {
    return Column(
      children: [
        if (_image != null)
          FutureBuilder(
            future: _image!.readAsBytes(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done &&
                  snapshot.hasData) {
                return Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: MemoryImage(snapshot.data!),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              } else {
                return const CircularProgressIndicator();
              }
            },
          )
        else
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text("No image selected")),
          ),
        const SizedBox(height: 12),

        // Gallery & Camera buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: const Text("Gallery"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(width: 20),
            ElevatedButton.icon(
              onPressed: () => _pickImage(ImageSource.camera),
              icon: const Icon(Icons.camera_alt),
              label: const Text("Camera"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // ✅ Farmer manual description input
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _descController,
            decoration: InputDecoration(
              hintText: "Enter description of waste",
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Categorize Button
        ElevatedButton.icon(
          onPressed: () async {
            if (_image == null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please select an image first")),
              );
              return;
            }
            if (_descController.text.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Please enter a description")),
              );
              return;
            }

            try {
              final bytes = await _image!.readAsBytes();
              String base64Image =
                  "data:image/jpeg;base64,${base64Encode(bytes)}";

              final response = await http.post(
                Uri.parse(
                    "https://genkit-service-kt2c.onrender.com/categorize"),
                headers: {"Content-Type": "application/json"},
                body: jsonEncode({
                  "photoDataUri": base64Image,
                  "description": _descController.text.trim(),
                }),
              );

              if (response.statusCode == 200) {
                final result = jsonDecode(response.body);
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Categorization Result"),
                    content: Text(
                      "Category: ${result['category']}\nSuitability: ${result['suitability']}",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              } else {
                throw Exception("Failed: ${response.body}");
              }
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: $e")),
              );
            }
          },
          icon: const Icon(Icons.analytics),
          label: const Text("Categorize Waste"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ],
    );
  }

  Widget _buyersScreen() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: buyers.length,
      itemBuilder: (context, index) {
        final buyer = buyers[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(buyer['name']!),
            subtitle: Text(buyer['location']!),
            trailing: Text(buyer['contact']!),
          ),
        );
      },
    );
  }

  Widget _filterScreen() =>
      const Center(child: Text("Filter Screen - Coming Soon"));
  Widget _transactionsScreen() =>
      const Center(child: Text("Transactions Screen - Coming Soon"));
  Widget _notificationsScreen() =>
      const Center(child: Text("Notifications Screen - Coming Soon"));

  Widget _profileScreen() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 55,
            backgroundColor: Colors.green.shade100,
            child: const Icon(Icons.person, size: 60, color: Colors.green),
          ),
          const SizedBox(height: 15),
          Text(widget.farmerName,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(role: "farmer"),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onNavTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.storefront), label: "Buyers"),
          BottomNavigationBarItem(
              icon: Icon(Icons.filter_list), label: "Filter"),
          BottomNavigationBarItem(
              icon: Icon(Icons.attach_money), label: "Transactions"),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
