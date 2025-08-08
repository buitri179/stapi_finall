import 'package:flutter/material.dart';
import '../models/place_model.dart';
import '../services/api_service.dart';
import '../widgets/category_button.dart';
import '../widgets/destination_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Place>> _placesFuture;

  @override
  void initState() {
    super.initState();
    // Gọi API ngay khi màn hình được tạo
    _placesFuture = _apiService.getAllPlace();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildHeader(),
          _buildBody(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // Widget xây dựng phần Header
  Widget _buildHeader() {
    return Container(
      height: 250,
      decoration: const BoxDecoration(
        color: Color(0xFF6A5AE0),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hi Guy!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Where are you going next?',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget xây dựng phần Thân (Body)
  Widget _buildBody() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Phần nền trắng dưới
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50), // Khoảng trống cho search bar
              
              // Phần danh mục
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryButton(icon: Icons.hotel, label: 'Hotels', color: Colors.orange),
                  CategoryButton(icon: Icons.flight, label: 'Flights', color: Colors.pink),
                  CategoryButton(icon: Icons.dashboard, label: 'All', color: Colors.cyan),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // Tiêu đề Popular Destinations
              const Text(
                'Popular Destinations',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              // Danh sách địa điểm có thể cuộn
              _buildPopularDestinationsList(),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
        // Thanh tìm kiếm (nằm đè lên trên)
        Positioned(
          top: -30,
          left: 24,
          right: 24,
          child: _buildSearchBar(),
        ),
      ],
    );
  }

  // Widget xây dựng thanh tìm kiếm
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search your destination',
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget xây dựng danh sách các địa điểm
  Widget _buildPopularDestinationsList() {
    return Container(
      height: 250,
      child: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No destinations found.'));
          }

          final places = snapshot.data!;
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: places.length,
            itemBuilder: (context, index) {
              return DestinationCard(place: places[index]);
            },
          );
        },
      ),
    );
  }

  // Widget xây dựng Bottom Navigation Bar
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF6A5AE0),
      unselectedItemColor: Colors.grey,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorites'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
      currentIndex: 0, // Đặt tab Home là tab được chọn
      onTap: (index) {
        // Xử lý logic khi nhấn vào các tab khác
      },
    );
  }
}