import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../widgets/bottom_nav_bar.dart';

List<Map<String, dynamic>> cartItems = [
  {
    'product': dummyProducts[0],
    'quantity': 1,
    'size': 'M',
    'color': 'Black',
  },
  {
    'product': dummyProducts[1],
    'quantity': 1,
    'size': 'S',
    'color': 'Gold',
  },
];

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get _subtotal {
    double total = 0;
    for (var item in cartItems) {
      total += (item['product'] as Product).price * item['quantity'];
    }
    return total;
  }

  double get _shipping => _subtotal > 500 ? 0 : 25;
  double get _total => _subtotal + _shipping;

  void _removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  void _updateQuantity(int index, int qty) {
    setState(() {
      if (qty < 1) {
        cartItems.removeAt(index);
      } else {
        cartItems[index]['quantity'] = qty;
      }
    });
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
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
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
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'YOUR BAG',
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 28,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                            letterSpacing: 4,
                          ),
                        ),
                        Text(
                          '${cartItems.length} ITEMS',
                          style: GoogleFonts.montserrat(
                            fontSize: 10,
                            color: const Color(0xFFC9A84C),
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                    if (cartItems.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            cartItems.clear();
                          });
                        },
                        child: Text(
                          'CLEAR ALL',
                          style: GoogleFonts.montserrat(
                            fontSize: 10,
                            color: Colors.white38,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Empty state
          if (cartItems.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFC9A84C).withOpacity(0.3),
                          width: 0.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: Color(0xFFC9A84C),
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'YOUR BAG IS EMPTY',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 24,
                        color: Colors.white,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Discover our luxury collection',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        color: Colors.white38,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 32),
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, '/products'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFC9A84C),
                            width: 0.5,
                          ),
                        ),
                        child: Text(
                          'EXPLORE COLLECTION',
                          style: GoogleFonts.montserrat(
                            fontSize: 11,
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

          // Cart items
          if (cartItems.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = cartItems[index];
                    final product = item['product'] as Product;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 24),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        border: Border.all(
                          color:
                              const Color(0xFFC9A84C).withOpacity(0.1),
                          width: 0.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Product image
                          ClipRRect(
                            child: Image.network(
                              product.imageUrl,
                              width: 90,
                              height: 110,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => Container(
                                width: 90,
                                height: 110,
                                color: const Color(0xFF1A1A1A),
                                child: const Icon(
                                  Icons.image_outlined,
                                  color: Color(0xFFC9A84C),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Product info
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        product.name.toUpperCase(),
                                        style: GoogleFonts.montserrat(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          letterSpacing: 1,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () => _removeItem(index),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white38,
                                        size: 16,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  'SIZE ${item['size']}  ·  ${item['color']}',
                                  style: GoogleFonts.montserrat(
                                    fontSize: 10,
                                    color: Colors.white38,
                                    letterSpacing: 1,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '\$${product.price.toStringAsFixed(0)}',
                                      style:
                                          GoogleFonts.cormorantGaramond(
                                        fontSize: 20,
                                        color: const Color(0xFFC9A84C),
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),

                                    // Quantity controls
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () => _updateQuantity(
                                              index,
                                              item['quantity'] - 1),
                                          child: Container(
                                            width: 28,
                                            height: 28,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.white24,
                                                width: 0.5,
                                              ),
                                            ),
                                            child: const Icon(
                                              Icons.remove,
                                              color: Colors.white,
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: 36,
                                          height: 28,
                                          color: const Color(0xFF1A1A1A),
                                          child: Center(
                                            child: Text(
                                              '${item['quantity']}',
                                              style: GoogleFonts
                                                  .cormorantGaramond(
                                                fontSize: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => _updateQuantity(
                                              index,
                                              item['quantity'] + 1),
                                          child: Container(
                                            width: 28,
                                            height: 28,
                                            color:
                                                const Color(0xFFC9A84C),
                                            child: const Icon(
                                              Icons.add,
                                              color: Colors.black,
                                              size: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  childCount: cartItems.length,
                ),
              ),
            ),

          // Order summary
          if (cartItems.isNotEmpty)
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  border: Border.all(
                    color: const Color(0xFFC9A84C).withOpacity(0.2),
                    width: 0.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ORDER SUMMARY',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        color: const Color(0xFFC9A84C),
                        letterSpacing: 3,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _summaryRow('SUBTOTAL',
                        '\$${_subtotal.toStringAsFixed(0)}'),
                    const SizedBox(height: 12),
                    _summaryRow(
                      'SHIPPING',
                      _shipping == 0
                          ? 'COMPLIMENTARY'
                          : '\$${_shipping.toStringAsFixed(0)}',
                      valueColor: _shipping == 0
                          ? const Color(0xFFC9A84C)
                          : null,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 0.5,
                      color: Colors.white12,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'TOTAL',
                          style: GoogleFonts.montserrat(
                            fontSize: 13,
                            color: Colors.white,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '\$${_total.toStringAsFixed(0)}',
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 28,
                            color: const Color(0xFFC9A84C),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Checkout button
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, '/checkout'),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        color: const Color(0xFFC9A84C),
                        child: Center(
                          child: Text(
                            'PROCEED TO CHECKOUT',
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

                    // Continue shopping
                    GestureDetector(
                      onTap: () =>
                          Navigator.pushNamed(context, '/products'),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color:
                                const Color(0xFFC9A84C).withOpacity(0.3),
                            width: 0.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'CONTINUE SHOPPING',
                            style: GoogleFonts.montserrat(
                              fontSize: 12,
                              color: Colors.white60,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  Widget _summaryRow(String label, String value,
      {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            color: Colors.white38,
            letterSpacing: 2,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            color: valueColor ?? Colors.white60,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}