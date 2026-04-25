import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;
  String _selectedSize = 'M';
  String _selectedColor = 'Black';
  bool _isWishlisted = false;

  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];
  final List<Map<String, dynamic>> _colors = [
    {'name': 'Black', 'color': const Color(0xFF0A0A0A)},
    {'name': 'White', 'color': const Color(0xFFFAF7F2)},
    {'name': 'Gold', 'color': const Color(0xFFC9A84C)},
    {'name': 'Navy', 'color': const Color(0xFF1A1A3E)},
    {'name': 'Beige', 'color': const Color(0xFFE8DCC8)},
  ];

  @override
  Widget build(BuildContext context) {
    final product =
        ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          // Hero Image App Bar
          SliverAppBar(
            expandedHeight: 480,
            pinned: true,
            backgroundColor: const Color(0xFF0A0A0A),
            elevation: 0,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isWishlisted = !_isWishlisted;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      _isWishlisted
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: _isWishlisted
                          ? const Color(0xFFC9A84C)
                          : Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.share_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (c, e, s) => Container(
                      color: const Color(0xFF1A1A1A),
                      child: const Icon(
                        Icons.image_outlined,
                        color: Color(0xFFC9A84C),
                        size: 60,
                      ),
                    ),
                  ),
                  // Bottom gradient
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Color(0xFF0A0A0A),
                          ],
                          stops: [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Category tag
                  Positioned(
                    top: 80,
                    left: 24,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        border: Border.all(
                          color: const Color(0xFFC9A84C),
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        product.category.toUpperCase(),
                        style: GoogleFonts.montserrat(
                          fontSize: 9,
                          color: const Color(0xFFC9A84C),
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product details
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and price row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.name.toUpperCase(),
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                            letterSpacing: 2,
                            height: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        '\$${product.price.toStringAsFixed(0)}',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 28,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFC9A84C),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Rating
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        return Icon(
                          index < product.rating.floor()
                              ? Icons.star
                              : Icons.star_border,
                          color: const Color(0xFFC9A84C),
                          size: 14,
                        );
                      }),
                      const SizedBox(width: 8),
                      Text(
                        '${product.rating} · 48 reviews',
                        style: GoogleFonts.montserrat(
                          fontSize: 10,
                          color: Colors.white38,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    height: 0.5,
                    color: Colors.white12,
                  ),

                  const SizedBox(height: 24),

                  // Description
                  Text(
                    'DESCRIPTION',
                    style: GoogleFonts.montserrat(
                      fontSize: 10,
                      color: const Color(0xFFC9A84C),
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product.description,
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 16,
                      color: Colors.white60,
                      height: 1.8,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Size selection
                  Text(
                    'SELECT SIZE',
                    style: GoogleFonts.montserrat(
                      fontSize: 10,
                      color: const Color(0xFFC9A84C),
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _sizes.map((size) {
                      final isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedSize = size;
                          });
                        },
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFC9A84C)
                                : Colors.transparent,
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFFC9A84C)
                                  : Colors.white24,
                              width: 0.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              size,
                              style: GoogleFonts.montserrat(
                                fontSize: 11,
                                color: isSelected
                                    ? Colors.black
                                    : Colors.white60,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),

                  // Color selection
                  Text(
                    'SELECT COLOR',
                    style: GoogleFonts.montserrat(
                      fontSize: 10,
                      color: const Color(0xFFC9A84C),
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: _colors.map((colorMap) {
                      final isSelected =
                          _selectedColor == colorMap['name'];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedColor = colorMap['name'];
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: colorMap['color'],
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFFC9A84C)
                                  : Colors.white24,
                              width: isSelected ? 2 : 0.5,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 32),

                  // Quantity
                  Text(
                    'QUANTITY',
                    style: GoogleFonts.montserrat(
                      fontSize: 10,
                      color: const Color(0xFFC9A84C),
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (_quantity > 1) {
                            setState(() => _quantity--);
                          }
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.white24,
                              width: 0.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.remove,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      Container(
                        width: 60,
                        height: 40,
                        decoration: const BoxDecoration(
                          border: Border.symmetric(
                            horizontal: BorderSide(
                              color: Colors.transparent,
                            ),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '$_quantity',
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() => _quantity++);
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.white24,
                              width: 0.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Add to cart button
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'ADDED TO YOUR BAG',
                            style: GoogleFonts.montserrat(
                              fontSize: 11,
                              color: Colors.black,
                              letterSpacing: 2,
                            ),
                          ),
                          backgroundColor: const Color(0xFFC9A84C),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                      );
                      Navigator.pushNamed(context, '/cart');
                    },
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      color: const Color(0xFFC9A84C),
                      child: Center(
                        child: Text(
                          'ADD TO BAG  —  \$${(product.price * _quantity).toStringAsFixed(0)}',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // View cart button
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, '/cart'),
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFC9A84C).withOpacity(0.4),
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'VIEW BAG',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.white70,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}