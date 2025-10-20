import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> _categories = const [
    {
      'name': 'Electronics',
      'icon': Icons.devices_rounded,
      'color': Color(0xFF3B82F6),
      'itemCount': 1234,
      'image': 'https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400',
    },
    {
      'name': 'Fashion',
      'icon': Icons.checkroom_rounded,
      'color': Color(0xFFEC4899),
      'itemCount': 2156,
      'image': 'https://images.unsplash.com/photo-1445205170230-053b83016050?w=400',
    },
    {
      'name': 'Home & Living',
      'icon': Icons.home_rounded,
      'color': Color(0xFF10B981),
      'itemCount': 987,
      'image': 'https://images.unsplash.com/photo-1556228453-efd6c1ff04f6?w=400',
    },
    {
      'name': 'Beauty',
      'icon': Icons.face_rounded,
      'color': Color(0xFFF59E0B),
      'itemCount': 654,
      'image': 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400',
    },
    {
      'name': 'Sports',
      'icon': Icons.sports_basketball_rounded,
      'color': Color(0xFFEF4444),
      'itemCount': 432,
      'image': 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400',
    },
    {
      'name': 'Books',
      'icon': Icons.menu_book_rounded,
      'color': Color(0xFF8B5CF6),
      'itemCount': 1543,
      'image': 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?w=400',
    },
    {
      'name': 'Toys & Games',
      'icon': Icons.toys_rounded,
      'color': Color(0xFFF97316),
      'itemCount': 876,
      'image': 'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=400',
    },
    {
      'name': 'Groceries',
      'icon': Icons.shopping_basket_rounded,
      'color': Color(0xFF059669),
      'itemCount': 3210,
      'image': 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=400',
    },
    {
      'name': 'Health',
      'icon': Icons.health_and_safety_rounded,
      'color': Color(0xFF06B6D4),
      'itemCount': 543,
      'image': 'https://images.unsplash.com/photo-1505751172876-fa1923c5c528?w=400',
    },
    {
      'name': 'Automotive',
      'icon': Icons.directions_car_rounded,
      'color': Color(0xFF64748B),
      'itemCount': 321,
      'image': 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=400',
    },
    {
      'name': 'Pet Supplies',
      'icon': Icons.pets_rounded,
      'color': Color(0xFFA855F7),
      'itemCount': 234,
      'image': 'https://images.unsplash.com/photo-1415369629372-26f2fe60c467?w=400',
    },
    {
      'name': 'Office',
      'icon': Icons.business_center_rounded,
      'color': Color(0xFF6366F1),
      'itemCount': 567,
      'image': 'https://images.unsplash.com/photo-1497366216548-37526070297c?w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(
            color: Color(0xFF1E4D4A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E4D4A)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1E4D4A)),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Featured Categories Banner
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF2D5F5D),
                    Color(0xFF3D6F6D),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2D5F5D).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Explore',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Browse ${_categories.length} categories',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.category,
                      size: 32,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Categories Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _buildCategoryCard(_categories[index]);
                },
                childCount: _categories.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> category) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            // Navigate to category products
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Image
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.network(
                      category['image'],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 120,
                          color: category['color'].withOpacity(0.2),
                          child: Icon(
                            category['icon'],
                            size: 48,
                            color: category['color'],
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${category['itemCount']}+',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Category Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: category['color'].withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  category['icon'],
                                  size: 20,
                                  color: category['color'],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  category['name'],
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E4D4A),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${category['itemCount']} items',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: category['color'].withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Explore',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: category['color'],
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward,
                              size: 14,
                              color: category['color'],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}