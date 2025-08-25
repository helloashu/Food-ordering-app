import 'package:flutter/material.dart';
import '../models/food_item.dart';
import 'package:provider/provider.dart';
import '../models/cart_provider.dart';
import 'cart_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum DrawerSection {
  home,
  orders,
  favorites,
  offers,
  settings,
  about,
  help,
  logout,
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _selectedCategory = 'All';
  bool _vegMode = false;
  DrawerSection? _drawerSection = DrawerSection.home;

  static final List<FoodItem> _foodItems = [
    FoodItem(
      id: '1',
      name: 'Pizza',
      imageUrl: 'https://images.unsplash.com/photo-1542281286-9e0a16bb7366',
      price: 8.99,
      category: 'Pizza',
      description: 'Delicious cheese pizza with fresh ingredients.',
      isVeg: true,
    ),
    FoodItem(
      id: '2',
      name: 'Burger',
      imageUrl: 'https://images.unsplash.com/photo-1550547660-d9450f859349',
      price: 5.49,
      category: 'Burger',
      description: 'Juicy beef burger with lettuce and tomato.',
      isVeg: false,
    ),
    FoodItem(
      id: '3',
      name: 'Pasta',
      imageUrl: 'https://images.unsplash.com/photo-1523987355523-c7b5b0723c6a',
      price: 7.99,
      category: 'Italian',
      description: 'Classic Italian pasta with tomato sauce.',
      isVeg: true,
    ),
    FoodItem(
      id: '4',
      name: 'Salad',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 4.99,
      category: 'Healthy',
      description: 'Fresh green salad with a light dressing.',
      isVeg: true,
    ),
    FoodItem(
      id: '5',
      name: 'Paneer Tikka',
      imageUrl: 'https://images.unsplash.com/photo-1516685018646-5499d0a7d42f',
      price: 6.99,
      category: 'Indian',
      description: 'Spicy grilled paneer cubes with veggies.',
      isVeg: true,
    ),
    FoodItem(
      id: '6',
      name: 'Chicken Curry',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 9.99,
      category: 'Indian',
      description: 'Rich and flavorful chicken curry.',
      isVeg: false,
    ),
    FoodItem(
      id: '7',
      name: 'Fish Fry',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 10.99,
      category: 'Seafood',
      description: 'Crispy fried fish with spices.',
      isVeg: false,
    ),
    FoodItem(
      id: '8',
      name: 'Egg Curry',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 7.49,
      category: 'Indian',
      description: 'Eggs cooked in spicy curry sauce.',
      isVeg: false,
    ),
    // Paneer items
    FoodItem(
      id: '9',
      name: 'Paneer Butter Masala',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 8.99,
      category: 'Paneer',
      description: 'Creamy paneer cubes in a rich tomato gravy.',
      isVeg: true,
    ),
    FoodItem(
      id: '10',
      name: 'Paneer Tikka',
      imageUrl: 'https://images.unsplash.com/photo-1516685018646-5499d0a7d42f',
      price: 7.49,
      category: 'Paneer',
      description: 'Grilled paneer cubes with spices and veggies.',
      isVeg: true,
    ),
    FoodItem(
      id: '11',
      name: 'Chilli Paneer',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 7.99,
      category: 'Paneer',
      description: 'Paneer tossed in spicy Indo-Chinese sauce.',
      isVeg: true,
    ),
    // Rice items
    FoodItem(
      id: '12',
      name: 'Jeera Rice',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 4.99,
      category: 'Rice',
      description: 'Basmati rice flavored with cumin seeds.',
      isVeg: true,
    ),
    FoodItem(
      id: '13',
      name: 'Fried Rice',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 6.49,
      category: 'Rice',
      description: 'Stir-fried rice with vegetables and sauces.',
      isVeg: true,
    ),
    FoodItem(
      id: '14',
      name: 'Veg Biryani',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 8.49,
      category: 'Rice',
      description: 'Aromatic rice cooked with vegetables and spices.',
      isVeg: true,
    ),
    // Kadi items
    FoodItem(
      id: '15',
      name: 'Gujarati Kadi',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 5.99,
      category: 'Kadi',
      description: 'Traditional Gujarati yogurt-based curry.',
      isVeg: true,
    ),
    FoodItem(
      id: '16',
      name: 'Punjabi Kadi Pakora',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 6.99,
      category: 'Kadi',
      description: 'Spicy Punjabi kadi with fried pakoras.',
      isVeg: true,
    ),
    FoodItem(
      id: '17',
      name: 'Sindhi Kadi',
      imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
      price: 6.49,
      category: 'Kadi',
      description: 'Tangy Sindhi-style kadi with vegetables.',
      isVeg: true,
    ),
  ];

  List<String> get _categories => [
    'All',
    ...{for (var item in _foodItems) item.category},
  ];

  List<FoodItem> get _filteredItems => _selectedCategory == 'All'
      ? _foodItems.where((item) => !_vegMode || item.isVeg).toList()
      : _foodItems
            .where(
              (item) =>
                  item.category == _selectedCategory &&
                  (!_vegMode || item.isVeg),
            )
            .toList();

  List<FoodItem> get _featuredItems => _foodItems.take(2).toList();

  void _onDrawerItemTap(DrawerSection section) {
    setState(() {
      _drawerSection = section;
      switch (section) {
        case DrawerSection.home:
          _selectedIndex = 0;
          Navigator.pop(context);
          break;
        case DrawerSection.orders:
          _selectedIndex = 2;
          Navigator.pop(context);
          break;
        case DrawerSection.favorites:
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (_) => const _SimpleDialog(
              title: 'Favorites',
              content: 'Your favorite dishes will appear here.',
            ),
          );
          break;
        case DrawerSection.offers:
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (_) => const _SimpleDialog(
              title: 'Offers / Coupons',
              content: 'No offers available right now.',
            ),
          );
          break;
        case DrawerSection.settings:
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (_) => const _SimpleDialog(
              title: 'Settings',
              content: 'Settings options coming soon.',
            ),
          );
          break;
        case DrawerSection.about:
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (_) => const _SimpleDialog(
              title: 'About App',
              content:
                  'Book My Food\nVersion 1.0.0\nDeveloper: Ashutosh Yadav\nAll rights reserved.',
            ),
          );
          break;
        case DrawerSection.help:
          Navigator.pop(context);
          showDialog(
            context: context,
            builder: (_) => const _SimpleDialog(
              title: 'Help / Contact Us',
              content:
                  'Support: ashutoshyadav05556@gmail.com\nPhone: +917275758990',
            ),
          );
          break;
        case DrawerSection.logout:
          Navigator.pop(context);
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/login',
            (route) => false,
          );
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _AppDrawer(selected: _drawerSection, onTap: _onDrawerItemTap),
      appBar: AppBar(
        title: const Text('Book My Food'),
        // Remove the old popup menu
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // Home tab
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Location Bar (removed as requested)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      // Removed location icon and text
                      // Removed notification and favorite icons
                    ],
                  ),
                ),
                // Search Bar + Veg Mode
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search for restaurants, dishes, or... ',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.grey[200],
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 8,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        children: [
                          const Text(
                            'VEG MODE',
                            style: TextStyle(fontSize: 10),
                          ),
                          Switch(
                            value: _vegMode,
                            onChanged: (v) => setState(() => _vegMode = v),
                            activeColor: Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Category Quick-Access
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  child: SizedBox(
                    height: 80,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _CategoryChip(
                            icon: Icons.fastfood,
                            label: 'All',
                            selected: _selectedCategory == 'All',
                            onTap: () =>
                                setState(() => _selectedCategory = 'All'),
                          ),
                          _CategoryChip(
                            icon: Icons.restaurant,
                            label: 'Indian',
                            selected: _selectedCategory == 'Indian',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Indian'),
                          ),
                          _CategoryChip(
                            icon: Icons.emoji_food_beverage,
                            label: 'Paneer',
                            selected: _selectedCategory == 'Paneer',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Paneer'),
                          ),
                          _CategoryChip(
                            icon: Icons.ramen_dining,
                            label: 'Rice',
                            selected: _selectedCategory == 'Rice',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Rice'),
                          ),
                          _CategoryChip(
                            icon: Icons.local_pizza,
                            label: 'Pizza',
                            selected: _selectedCategory == 'Pizza',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Pizza'),
                          ),
                          _CategoryChip(
                            icon: Icons.rice_bowl,
                            label: 'Kadi',
                            selected: _selectedCategory == 'Kadi',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Kadi'),
                          ),
                          _CategoryChip(
                            icon: Icons.lunch_dining,
                            label: 'Burger',
                            selected: _selectedCategory == 'Burger',
                            onTap: () =>
                                setState(() => _selectedCategory = 'Burger'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // All Restaurants Section
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'All Restaurants',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                ),
                // Food List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _filteredItems.length,
                  itemBuilder: (context, index) {
                    final item = _filteredItems[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.imageUrl,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                SizedBox.shrink(),
                          ),
                        ),
                        title: Row(
                          children: [
                            Icon(
                              item.isVeg ? Icons.circle : Icons.stop,
                              color: item.isVeg ? Colors.green : Colors.red,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                item.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                            Row(
                              children: [
                                Text(
                                  '₹${item.price.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                const Text(
                                  '4.8',
                                  style: TextStyle(fontSize: 12),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green[100],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    '20% OFF',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Provider.of<CartProvider>(
                              context,
                              listen: false,
                            ).addToCart(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${item.name} added to cart!'),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Add'),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          // Cart tab
          const CartScreen(),
          // Orders tab
          const OrdersScreen(),
          // Profile tab
          const ProfileScreen(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              onPressed: () {},
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF2EDED),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          selectedLabelStyle: const TextStyle(color: Colors.black),
          unselectedLabelStyle: const TextStyle(color: Colors.black),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          backgroundColor: const Color(0xFFF2EDED),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.black),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart, color: Colors.black),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long, color: Colors.black),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.black),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryChip({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: selected ? 6 : 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SimpleDialog extends StatelessWidget {
  final String title;
  final String content;
  const _SimpleDialog({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}

class _AppDrawer extends StatelessWidget {
  final DrawerSection? selected;
  final ValueChanged<DrawerSection> onTap;
  const _AppDrawer({required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFFFFF1F1),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.red),
              child: Center(
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            _DrawerItem(
              icon: Icons.home,
              label: 'Home',
              selected: selected == DrawerSection.home,
              onTap: () => onTap(DrawerSection.home),
            ),
            _DrawerItem(
              icon: Icons.receipt_long,
              label: 'My Orders',
              selected: selected == DrawerSection.orders,
              onTap: () => onTap(DrawerSection.orders),
            ),
            _DrawerItem(
              icon: Icons.favorite_border,
              label: 'Favorites',
              selected: selected == DrawerSection.favorites,
              onTap: () => onTap(DrawerSection.favorites),
            ),
            _DrawerItem(
              icon: Icons.local_offer,
              label: 'Offers / Coupons',
              selected: selected == DrawerSection.offers,
              onTap: () => onTap(DrawerSection.offers),
            ),
            _DrawerItem(
              icon: Icons.settings,
              label: 'Settings',
              selected: selected == DrawerSection.settings,
              onTap: () => onTap(DrawerSection.settings),
            ),
            _DrawerItem(
              icon: Icons.info_outline,
              label: 'About App',
              selected: selected == DrawerSection.about,
              onTap: () => onTap(DrawerSection.about),
            ),
            _DrawerItem(
              icon: Icons.help_outline,
              label: 'Help / Contact Us',
              selected: selected == DrawerSection.help,
              onTap: () => onTap(DrawerSection.help),
            ),
            const Divider(),
            _DrawerItem(
              icon: Icons.logout,
              label: 'Logout',
              selected: selected == DrawerSection.logout,
              onTap: () => onTap(DrawerSection.logout),
              isLogout: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool isLogout;
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFFFE5E5) : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: selected
                ? const Border(left: BorderSide(color: Colors.red, width: 4))
                : null,
          ),
          child: Row(
            children: [
              Icon(icon, color: isLogout ? Colors.red : Colors.black),
              const SizedBox(width: 16),
              Text(
                label,
                style: TextStyle(
                  color: isLogout ? Colors.red : Colors.black,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
