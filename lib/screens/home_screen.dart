import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_first_app/app_theme.dart';
import 'package:my_first_app/providers/cart_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = ['Fruits', 'Biscuit', 'Lainnya'];
  final Map<int, bool> _likedProducts = {};

  // FIX: semua path gambar → assets/image/ (tanpa 's', tanpa subfolder products/)
  final List<Map<String, dynamic>> _products = [
    {
      'id': '1',
      'name': 'Strawberry\nChocolate',
      'desc': '100g • Swiss Origin',
      'price': 'Rp 45.000',
      'rawPrice': 45000.0,
      'tag': 'TERLARIS',
      'image': 'assets/strawberry_chocolate.png',
      'weight': '100g • Swiss Origin',
    },
    {
      'id': '2',
      'name': 'Biscuit Choco',
      'desc': '200g • Produk Lokal',
      'price': 'Rp 28.000',
      'rawPrice': 28000.0,
      'tag': '',
      'image': 'assets/biscuit_choco.png',
      'weight': '200g • Produk Lokal',
    },
    {
      'id': '3',
      'name': 'Dark Chocolate',
      'desc': '150g • 72% Cocoa',
      'price': 'Rp 35.000',
      'rawPrice': 35000.0,
      'tag': 'BARU',
      'image': 'assets/dark_chocolate.png',
      'weight': '150g • 72% Cocoa',
    },
    {
      'id': '4',
      'name': 'Milk Chocolate',
      'desc': '120g • Premium',
      'price': 'Rp 32.000',
      'rawPrice': 32000.0,
      'tag': '',
      'image': 'assets/milk_chocolate.png',
      'weight': '120g • Premium',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkChocolate,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildPromoBanner(),
              _buildDiscountBanner(),
              _buildCategorySection(),
              _buildPopularProducts(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dipped Delights',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 2),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.3), width: 0.5),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.location_on, size: 10, color: AppColors.gold),
                    SizedBox(width: 3),
                    Text(
                      'SELAMAT DATANG',
                      style: TextStyle(
                          fontSize: 9, color: AppColors.gold, letterSpacing: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Stack(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.gold, width: 1.5),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => Container(
                      color: AppColors.cardBg,
                      child: const Icon(Icons.person,
                          color: AppColors.greyText, size: 26),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                      color: AppColors.gold, shape: BoxShape.circle),
                  child: const Center(
                    child: Text('2',
                        style: TextStyle(
                            fontSize: 7,
                            color: AppColors.darkChocolate,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(23),
          border: Border.all(color: const Color(0xFF5C3520), width: 0.5),
        ),
        child: const Row(
          children: [
            SizedBox(width: 16),
            Icon(Icons.search, color: AppColors.greyText, size: 20),
            SizedBox(width: 10),
            Text('Cari produk cokelat...',
                style: TextStyle(color: AppColors.greyText, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 18, 20, 0),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF5C2E0E), Color(0xFF3D1A08)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20, top: -20,
            child: Container(
              width: 120, height: 120,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.07)),
            ),
          ),
          Positioned(
            right: 20, bottom: -30,
            child: Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.07)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cokelat Istimewa',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.creamWhite,
                        height: 1.2)),
                const Text('untuk Harimu',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.gold,
                        height: 1.2)),
                const SizedBox(height: 4),
                Text(
                  'Produk original dan eksklusif Indonesia,\ndikirim langsung ke rumahmu.',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.creamWhite.withValues(alpha: 0.7),
                      height: 1.4),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(20)),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Belanja Sekarang',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkChocolate)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward,
                          size: 14, color: AppColors.darkChocolate),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.cardBg,
        border: Border.all(color: const Color(0xFF5C3520), width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: AppColors.gold.withValues(alpha: 0.4), width: 0.5),
            ),
            child: const Text('PROMO\nSPESIAL',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gold,
                    letterSpacing: 1)),
          ),
          const SizedBox(width: 14),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dark Chocolate',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.creamWhite)),
              Text('Berlaku hingga 31 Mei 2025',
                  style: TextStyle(fontSize: 10, color: AppColors.greyText)),
            ],
          ),
          const Spacer(),
          const Text('30%',
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold)),
          const Text('\ndiskon',
              style: TextStyle(fontSize: 10, color: AppColors.greyText)),
        ],
      ),
    );
  }

  Widget _buildCategorySection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Kategori',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.creamWhite)),
              Text('Lihat Semua',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.gold.withValues(alpha: 0.8))),
            ],
          ),
        ),
        SizedBox(
          height: 38,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedCategory == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = index),
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.gold : AppColors.cardBg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: isSelected
                            ? AppColors.gold
                            : const Color(0xFF5C3520),
                        width: 1),
                  ),
                  child: Row(
                    children: [
                      if (index == 0) ...[
                        const Text('🍓', style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 4),
                      ] else if (index == 1) ...[
                        const Text('🍪', style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        _categories[index],
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.darkChocolate
                                : AppColors.creamWhite),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPopularProducts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 14),
          child: Text('Produk Populer',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.creamWhite)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemCount: _products.length,
            itemBuilder: (context, index) => _buildProductCard(index),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(int index) {
    final product = _products[index];
    final isLiked = _likedProducts[index] ?? false;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF5C3520), width: 0.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    product['image'],
                    width: double.infinity,
                    fit: BoxFit.cover,
                    // FIX: errorBuilder pakai nama parameter berbeda (bukan triple _)
                    errorBuilder: (ctx, err, stack) => Container(
                      color: AppColors.mediumChocolate,
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image_outlined,
                                color: AppColors.greyText, size: 32),
                            SizedBox(height: 4),
                            Text('Tambahkan\ngambar',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: AppColors.greyText, fontSize: 10)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if ((product['tag'] as String).isNotEmpty)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: product['tag'] == 'TERLARIS'
                            ? AppColors.gold
                            : const Color(0xFF8B4513),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        product['tag'],
                        style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: product['tag'] == 'TERLARIS'
                                ? AppColors.darkChocolate
                                : AppColors.creamWhite),
                      ),
                    ),
                  ),
                Positioned(
                  top: 8, right: 8,
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _likedProducts[index] = !isLiked),
                    child: Container(
                      width: 30, height: 30,
                      decoration: BoxDecoration(
                          color: AppColors.darkChocolate.withValues(alpha: 0.6),
                          shape: BoxShape.circle),
                      child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 16,
                          color: isLiked
                              ? Colors.red[400]
                              : AppColors.greyText),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product['name'],
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.creamWhite,
                        height: 1.2),
                    maxLines: 2),
                const SizedBox(height: 2),
                Text(product['desc'],
                    style: const TextStyle(
                        fontSize: 10, color: AppColors.greyText)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(product['price'],
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold)),
                    GestureDetector(
                      onTap: () {
                        context.read<CartProvider>().addItem(CartItem(
                              id: product['id'],
                              name: product['name'].replaceAll('\n', ' '),
                              weight: product['weight'],
                              imageUrl: product['image'],
                              price: product['rawPrice'],
                              quantity: 1,
                            ));
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                              '${product['name'].replaceAll('\n', ' ')} ditambahkan'),
                          backgroundColor: AppColors.gold,
                          duration: const Duration(seconds: 1),
                        ));
                      },
                      child: Container(
                        width: 30, height: 30,
                        decoration: const BoxDecoration(
                            color: AppColors.gold, shape: BoxShape.circle),
                        child: const Icon(Icons.add,
                            size: 18, color: AppColors.darkChocolate),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
