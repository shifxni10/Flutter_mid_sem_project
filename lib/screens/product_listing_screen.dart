import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/product_card.dart';

class ProductListingScreen extends StatefulWidget {
  const ProductListingScreen({super.key});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  String _selectedCategory = 'ALL';
  String _selectedSort = 'NEWEST';

  final List<String> _categories = [
    'ALL',
    'WOMEN',
    'MEN',
    'FOOTWEAR',
    'ACCESSORIES',
  ];

  final List<String> _sorts = [
    'NEWEST',
    'PRICE: LOW',
    'PRICE: HIGH',
    'TOP RATED',
  ];

  List<Product> get _filteredProducts {
    List<Product> filtered = _selectedCategory == 'ALL'
        ? dummyProducts
        : dummyProducts
            .where((p) =>
                p.category.toUpperCase() == _selectedCategory)
            .toList();

    switch (_selectedSort) {
      case 'PRICE: LOW':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'PRICE: HIGH':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'TOP RATED':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        break;
    }
    return filtered;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is String) {
      setState(() {
        _selectedCategory = args.toUpperCase();
      });
    }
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
            pinned: true,
            elevation: 0,
            automaticallyImplyLeading: false,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A0A0A),
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xFFC9A84C).withOpacity(0.2),
                      width: 0.5,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'THE COLLECTION',
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 28,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                            letterSpacing: 4,
                          ),
                        ),
                        Text(
                          '${_filteredProducts.length} PIECES',
                          style: GoogleFonts.montserrat(
                            fontSize: 10,
                            color: const Color(0xFFC9A84C),
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.tune,
                          color: Colors.white, size: 20),
                      onPressed: () => _showSortSheet(context),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Category filter
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFF111111),
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: _categories.map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 24),
                        padding: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isSelected
                                  ? const Color(0xFFC9A84C)
                                  : Colors.transparent,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Text(
                          cat,
                          style: GoogleFonts.montserrat(
                            fontSize: 11,
                            color: isSelected
                                ? const Color(0xFFC9A84C)
                                : Colors.white38,
                            letterSpacing: 2,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // Products grid
          _filteredProducts.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.inventory_2_outlined,
                          color: Color(0xFFC9A84C),
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'NO PIECES FOUND',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: Colors.white38,
                            letterSpacing: 3,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SliverPadding(
                  padding: const EdgeInsets.all(24),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.65,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return ProductCard(
                            product: _filteredProducts[index]);
                      },
                      childCount: _filteredProducts.length,
                    ),
                  ),
                ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }

  void _showSortSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111111),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
        side: BorderSide(
          color: Color(0xFFC9A84C),
          width: 0.5,
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SORT BY',
                style: GoogleFonts.montserrat(
                  fontSize: 11,
                  color: const Color(0xFFC9A84C),
                  letterSpacing: 4,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              ..._sorts.map((sort) {
                final isSelected = _selectedSort == sort;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedSort = sort;
                    });
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.white.withOpacity(0.05),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          sort,
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: isSelected
                                ? const Color(0xFFC9A84C)
                                : Colors.white60,
                            letterSpacing: 2,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check,
                            color: Color(0xFFC9A84C),
                            size: 16,
                          ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}