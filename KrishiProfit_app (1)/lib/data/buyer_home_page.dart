import 'package:flutter/material.dart';

class BuyerHomePage extends StatefulWidget {
  const BuyerHomePage({super.key});

  @override
  State<BuyerHomePage> createState() => _BuyerHomePageState();
}

class _BuyerHomePageState extends State<BuyerHomePage> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Sample product data
  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Rice Husk',
      'description': 'Dry rice husk, good for composting and animal bedding.',
      'pricePerKg': 5.0,
      'quantityAvailable': 100,
      'seller': 'Farmer John',
      'imageUrl': null,
    },
    {
      'name': 'Corn Stalks',
      'description': 'Fresh corn stalks, ideal for biomass fuel.',
      'pricePerKg': 3.5,
      'quantityAvailable': 50,
      'seller': 'Green Farms',
      'imageUrl': null,
    },
    {
      'name': 'Wheat Straw',
      'description': 'High quality wheat straw, perfect for mulch or feed.',
      'pricePerKg': 4.0,
      'quantityAvailable': 75,
      'seller': 'Sunny Acres',
      'imageUrl': null,
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_searchQuery.isEmpty) {
      return _products;
    } else {
      return _products.where((product) {
        final name = product['name'].toString().toLowerCase();
        final seller = product['seller'].toString().toLowerCase();
        return name.contains(_searchQuery.toLowerCase()) ||
            seller.contains(_searchQuery.toLowerCase());
      }).toList();
    }
  }

  // Sample notifications
  final List<String> _notifications = [
    'New product added: Rice Husk',
    'Farmer John replied to your message',
    'Transaction completed for Corn Stalks',
  ];

  // Sample chat messages
  final List<Map<String, String>> _chatMessages = [
    {
      'sender': 'Farmer John',
      'message': 'Hello, interested in selling rice husk?'
    },
    {'sender': 'You', 'message': 'Yes, please tell me the price.'},
    {'sender': 'Farmer John', 'message': 'It\'s \$5 per kg.'},
  ];

  // Sample transactions
  final List<Map<String, String>> _transactions = [
    {
      'item': 'Corn Stalks',
      'date': '2025-08-25',
      'amount': '\$175',
      'status': 'Completed',
    },
    {
      'item': 'Wheat Straw',
      'date': '2025-08-20',
      'amount': '\$200',
      'status': 'Pending',
    },
  ];

  // Cart list
  final List<Map<String, dynamic>> _cart = [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      _cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product['name']} added to cart')),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.agriculture,
                size: 50,
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product['description'],
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Price: \$${product['pricePerKg'].toStringAsFixed(2)} / kg',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Available: ${product['quantityAvailable']} kg',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Seller: ${product['seller']}',
                    style: TextStyle(
                        fontStyle: FontStyle.italic, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _addToCart(product),
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Add to Cart'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(product['name']),
                        content: Text(product['description']),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Home tab content
  Widget _buildHomeTab() {
    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search products or sellers...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.green.shade50,
            ),
            onChanged: (val) {
              setState(() {
                _searchQuery = val.trim();
              });
            },
          ),
        ),
        Expanded(
          child: _filteredProducts.isEmpty
              ? Center(
                  child: Text(
                    'No products found.',
                    style: theme.textTheme.bodyMedium,
                  ),
                )
              : ListView.builder(
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) =>
                      _buildProductCard(_filteredProducts[index]),
                ),
        ),
      ],
    );
  }

  // Notifications tab content
  Widget _buildNotificationsTab() {
    if (_notifications.isEmpty) {
      return const Center(child: Text('No notifications.'));
    }
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.notifications),
        title: Text(_notifications[i]),
      ),
    );
  }

  // Chat tab content
  Widget _buildChatTab() {
    if (_chatMessages.isEmpty) {
      return const Center(child: Text('No chat messages.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _chatMessages.length,
      itemBuilder: (_, i) {
        final msg = _chatMessages[i];
        bool isMe = msg['sender'] == 'You';
        return Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isMe ? Colors.green.shade200 : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment:
                  isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(
                  msg['sender']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(msg['message']!),
              ],
            ),
          ),
        );
      },
    );
  }

  // Transactions tab content
  Widget _buildTransactionsTab() {
    if (_transactions.isEmpty) {
      return const Center(child: Text('No transactions.'));
    }
    return ListView.builder(
      itemCount: _transactions.length,
      itemBuilder: (_, i) {
        final txn = _transactions[i];
        return ListTile(
          leading: const Icon(Icons.receipt_long),
          title: Text(txn['item']!),
          subtitle: Text('Date: ${txn['date']!} - Status: ${txn['status']!}'),
          trailing: Text(txn['amount']!),
        );
      },
    );
  }

  // Profile tab content (simple demo)
  Widget _buildProfileTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.green,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 20),
          const Text(
            'Buyer Profile',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('buyer@example.com'),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('+1 234 567 8900'),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              // Implement logout or edit profile
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile editing coming soon!')),
              );
            },
            icon: const Icon(Icons.edit),
            label: const Text('Edit Profile'),
          ),
        ],
      ),
    );
  }

  // Cart page
  Widget _buildCartPage() {
    if (_cart.isEmpty) {
      return const Center(child: Text('Your cart is empty.'));
    }
    return ListView.builder(
      itemCount: _cart.length,
      itemBuilder: (_, i) {
        final product = _cart[i];
        return ListTile(
          leading: const Icon(Icons.agriculture),
          title: Text(product['name']),
          subtitle:
              Text('Price: \$${product['pricePerKg'].toStringAsFixed(2)} / kg'),
          trailing: IconButton(
            icon: const Icon(Icons.remove_circle, color: Colors.red),
            onPressed: () {
              setState(() {
                _cart.removeAt(i);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${product['name']} removed from cart')),
              );
            },
          ),
        );
      },
    );
  }

  // Returns the widget for current selected tab
  Widget _getSelectedTab() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildNotificationsTab();
      case 2:
        return _buildChatTab();
      case 3:
        return _buildTransactionsTab();
      case 4:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentIndex == 0
              ? 'Home Page'
              : _currentIndex == 1
                  ? 'Notifications'
                  : _currentIndex == 2
                      ? 'Chat'
                      : _currentIndex == 3
                          ? 'Transactions'
                          : 'Profile',
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: _getSelectedTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green.shade700,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                // Show cart page in a modal bottom sheet or navigate to a new page
                showModalBottomSheet(
                  context: context,
                  builder: (_) => Scaffold(
                    appBar: AppBar(
                      title: const Text('Your Cart'),
                      backgroundColor: Colors.green.shade700,
                    ),
                    body: _buildCartPage(),
                  ),
                );
              },
              icon: const Icon(Icons.shopping_cart),
              label: Text('${_cart.length}'),
              backgroundColor: Colors.green.shade700,
            )
          : null,
    );
  }
}
