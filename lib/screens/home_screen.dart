import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _bannerController = PageController();
  int _currentBanner = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'image': 'assets/images/women2.jpg',
      'title': 'NEW COLLECTION',
      'subtitle': 'Spring / Summer 2025',
      'tag': 'WOMEN',
    },
    {
      'image': 'assets/images/men2.jpg',
      'title': 'THE GENTLEMAN',
      'subtitle': 'Tailored Perfection',
      'tag': 'MEN',
    },
    {
      'image': 'assets/images/watch1.jpg',
      'title': 'ACCESSORIES',
      'subtitle': 'Finest Craftsmanship',
      'tag': 'NEW',
    },
  ];

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'WOMEN',
      'image': 'assets/images/women1.jpg',
    },
    {
      'name': 'MEN',
      'image': 'assets/images/men1.jpg',
    },
    {
      'name': 'FOOTWEAR',
      'image': 'assets/images/shoe1.jpg',
    },
    {
      'name': 'ACCESSORIES',
      'image': 'assets/images/bag1.jpg',
    },
  ];

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: const Color(0xFF0A0A0A),
            floating: true,
            pinned: false,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white, size: 20),
                  onPressed: () {},
                ),
                Text(
                  'VELOUR',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    letterSpacing: 8,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search,
                          color: Colors.white, size: 20),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.shopping_bag_outlined,
                          color: Colors.white, size: 20),
                      onPressed: () {
                        Navigator.pushNamed(context, '/cart');
                      },
                    ),
                  ],
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0.5),
              child: Container(
                height: 0.5,
                color: const Color(0xFFC9A84C).withOpacity(0.2),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Banner Slider
                SizedBox(
                  height: 520,
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _bannerController,
                        itemCount: _banners.length,
                        onPageChanged: (index) {
                          setState(() => _currentBanner = index);
                        },
                        itemBuilder: (context, index) {
                          final banner = _banners[index];
                          return Stack(
                            children: [
                              // Banner Image — FIXED: Image.asset
                              Image.asset(
                                banner['image'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                errorBuilder: (c, e, s) => Container(
                                  color: const Color(0xFF1A1A1A),
                                ),
                              ),
                              // Gradient overlay
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Color(0xCC0A0A0A),
                                    ],
                                    stops: [0.4, 1.0],
                                  ),
                                ),
                              ),
                              // Banner text
                              Positioned(
                                bottom: 60,
                                left: 32,
                                right: 32,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: const Color(0xFFC9A84C),
                                          width: 0.5,
                                        ),
                                      ),
                                      child: Text(
                                        banner['tag'],
                                        style: GoogleFonts.montserrat(
                                          fontSize: 9,
                                          color: const Color(0xFFC9A84C),
                                          letterSpacing: 3,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      banner['title'],
                                      style: GoogleFonts.cormorantGaramond(
                                        fontSize: 42,
                                        fontWeight: FontWeight.w300,
                                        color: Colors.white,
                                        letterSpacing: 4,
                                        height: 1.0,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      banner['subtitle'],
                                      style: GoogleFonts.montserrat(
                                        fontSize: 11,
                                        color: Colors.white60,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    GestureDetector(
                                      onTap: () => Navigator.pushNamed(
                                          context, '/products'),
                                      child: Row(
                                        children: [
                                          Text(
                                            'EXPLORE NOW',
                                            style: GoogleFonts.montserrat(
                                              fontSize: 10,
                                              color: const Color(0xFFC9A84C),
                                              letterSpacing: 3,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            width: 40,
                                            height: 0.5,
                                            color: const Color(0xFFC9A84C),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      // Banner dots
                      Positioned(
                        bottom: 24,
                        right: 32,
                        child: Row(
                          children: List.generate(
                            _banners.length,
                            (index) => Container(
                              margin: const EdgeInsets.only(left: 6),
                              width: _currentBanner == index ? 20 : 4,
                              height: 1,
                              color: _currentBanner == index
                                  ? const Color(0xFFC9A84C)
                                  : Colors.white24,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 48),

                // Section — Shop by Category
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Container(
                        width: 3,
                        height: 16,
                        color: const Color(0xFFC9A84C),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'SHOP BY CATEGORY',
                        style: GoogleFonts.montserrat(
                          fontSize: 11,
                          color: Colors.white,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Categories Grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return GestureDetector(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/products',
                          arguments: cat['name'],
                        ),
                        child: Stack(
                          children: [
                            // Category image — FIXED: Image.asset
                            ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Image.asset(
                                cat['image'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                errorBuilder: (c, e, s) => Container(
                                  color: const Color(0xFF1A1A1A),
                                ),
                              ),
                            ),
                            // Overlay
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(2),
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Color(0xCC0A0A0A),
                                  ],
                                  stops: [0.4, 1.0],
                                ),
                              ),
                            ),
                            // Category name
                            Positioned(
                              bottom: 16,
                              left: 16,
                              right: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat['name'],
                                    style: GoogleFonts.cormorantGaramond(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  Container(
                                    width: 24,
                                    height: 0.5,
                                    color: const Color(0xFFC9A84C),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // Gold divider banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  color: const Color(0xFFC9A84C),
                  child: Center(
                    child: Text(
                      'FREE SHIPPING ON ORDERS OVER \$500',
                      style: GoogleFonts.montserrat(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        letterSpacing: 4,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // Section — New Arrivals
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 3,
                            height: 16,
                            color: const Color(0xFFC9A84C),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'NEW ARRIVALS',
                            style: GoogleFonts.montserrat(
                              fontSize: 11,
                              color: Colors.white,
                              letterSpacing: 4,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/products'),
                        child: Text(
                          'VIEW ALL',
                          style: GoogleFonts.montserrat(
                            fontSize: 10,
                            color: const Color(0xFFC9A84C),
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // New Arrivals horizontal scroll
                SizedBox(
                  height: 280,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: dummyProducts.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 16),
                        child: ProductCard(product: dummyProducts[index]),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // Section — Featured
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Container(
                        width: 3,
                        height: 16,
                        color: const Color(0xFFC9A84C),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'FEATURED PIECES',
                        style: GoogleFonts.montserrat(
                          fontSize: 11,
                          color: Colors.white,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Featured grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return ProductCard(product: dummyProducts[index + 4]);
                    },
                  ),
                ),

                const SizedBox(height: 48),

                // Bottom brand section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  color: const Color(0xFF111111),
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFC9A84C),
                            width: 0.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.diamond_outlined,
                          color: Color(0xFFC9A84C),
                          size: 20,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'VELOUR',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          letterSpacing: 10,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'LUXURY FASHION HOUSE',
                        style: GoogleFonts.montserrat(
                          fontSize: 9,
                          color: const Color(0xFFC9A84C),
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: 60,
                        height: 0.5,
                        color: const Color(0xFFC9A84C).withOpacity(0.4),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '© 2025 VELOUR. ALL RIGHTS RESERVED.',
                        style: GoogleFonts.montserrat(
                          fontSize: 8,
                          color: Colors.white24,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }
}