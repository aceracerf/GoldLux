import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:goldlux/controllers/product_controller.dart';
import 'package:goldlux/utils/app_textstyles.dart';
import 'package:goldlux/view/widgets/cart_screen.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:flutter_gradient_text/flutter_gradient_text.dart';

class HomeScreen extends StatefulWidget {
  
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Handle navigation based on index
    switch (index) {
      case 1: // Cart icon index
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CartScreen()),
        );
        break;
      // Add more cases for other navigation items if needed
    }
  }

  @override
  Widget build(BuildContext context) {
    final ProductController c = Get.put(ProductController());

    return Scaffold(
      backgroundColor: Color(0xFF0D0D0D),
      appBar: AppBar(
        // remove back arrow
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFF0D0D0D),
        title: Row(
          children: [
            Row(
              children: [
                Container(
                  width: 54,
                  height: 50,
                  child: Image.asset(
                    'assets/images/goldbar.png',
                    fit: BoxFit.cover,
                  ),
                ),
                GradientText(
                  Text('GoldLux', style: AppTextStyles.h3Bold().copyWith()),
                  colors: [
                    Color(0xffF9F295),
                    Color(0xffE0AA3E),
                    Color(0xffFAF398),
                    Color(0xffE8AF55),
                  ],
                  stops: [0.0, 0.23, 0.72, 1.00],
                ),
              ],
            ),
            Spacer(),
            Image.asset(
              'assets/images/notification.png',
              width: 24,
              height: 24,
              fit: BoxFit.cover,
            ),
          ],
        ),
        centerTitle: true,
      ),

      //body
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Stack(
                children: [
                  // Banner
                  Padding(
                    padding: EdgeInsets.only(top: 32),
                    child: Container(
                      width: double.infinity,
                      height: 186,
                      child: ClipRRect(
                        child: Image.asset(
                          'assets/images/banner.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  // Search bar
                  Padding(
                    padding: EdgeInsets.only(left: 16, right: 16, top: 8),
                    child: Container(
                      width: double.infinity,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFF1A1A1E),
                        border: GradientBoxBorder(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xffF9F295),
                              Color(0xffE0AA3E),
                              Color(0xffFAF398),
                              Color(0xffE8AF55),
                            ],
                            stops: [0.0, 0.23, 0.72, 1.00],
                          ),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        style: AppTextStyles.body().copyWith(
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: Image.asset(
                            'assets/images/search.png',
                            width: 24,
                            height: 24,
                          ),
                          hintText: 'ค้นหา',
                          hintStyle: AppTextStyles.body().copyWith(
                            color: Color(0xFF7A7A7A),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.only(top: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),

              // Categories
              Container(
                width: double.infinity,
                height: 127,
                color: Color(0xFF1A1A1E),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 8,
                    bottom: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'หมวดหมู่',
                        style: AppTextStyles.bodyBold().copyWith(
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),

                      // Row for categories
                      Expanded(
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/necklace.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'สร้อยคอ',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 36),
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/ring.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'แหวน',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 36),
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/earring.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'ต่างหู',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 36),
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/pendant.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'จี้',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 36),
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/bracelet.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'สร้อยข้อมือ',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: 36),
                            Column(
                              children: [
                                Container(
                                  width: 53,
                                  height: 53,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/bangle.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'กำไล',
                                  style: AppTextStyles.semi().copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 8),

              // best seller
              Container(
                width: double.infinity,
                height: 225,
                color: Color(0xFF1A1A1E),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 8,
                    bottom: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title and see all button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'สินค้าขายดี',
                            style: AppTextStyles.bodyBold().copyWith(
                              color: Colors.white,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'ดูทั้งหมด >',
                              style: AppTextStyles.body().copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Row for products
                      Obx(() {
                        if (c.isLoading.value) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (c.products.isEmpty) {
                          return const Center(
                            child: Text(
                              'ไม่พบสินค้า',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          );
                        }

                        return Container(
                          color: Color(0xFF1A1A1E),
                          height: 183, // กำหนดสูงของ Row
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: c.products.length,
                            itemBuilder: (context, index) {
                              final item = c.products[index];
                              return Container(
                                width: 139, // กำหนดความกว้างของแต่ละ card
                                margin: EdgeInsets.only(right: 8),
                                child: Card(
                                  color: Color(0xFF1A1A1E),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    side: BorderSide(color: Colors.transparent),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Color(0xFF0D0D0D),
                                            border: GradientBoxBorder(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0xffF9F295),
                                                  Color(0xffE0AA3E),
                                                  Color(0xffFAF398),
                                                  Color(0xffE8AF55),
                                                ],
                                                stops: [0.0, 0.23, 0.72, 1.00],
                                              ),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(8),
                                              topRight: Radius.circular(8),
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(8),
                                            ),
                                            child: Image.network(
                                              item['image'],
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xFF1A1A1E),
                                          border: GradientBoxBorder(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0xffF9F295),
                                                Color(0xffE0AA3E),
                                                Color(0xffFAF398),
                                                Color(0xffE8AF55),
                                              ],
                                              stops: [0.0, 0.23, 0.72, 1.00],
                                            ),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(8),
                                            bottomRight: Radius.circular(8),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Text(
                                                item['title'],
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTextStyles.semi()
                                                    .copyWith(
                                                      color: Colors.white,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 8),

              // All product
              Container(
                width: double.infinity,
                height: 40,
                color: Color(0xFF1A1A1E),
                child: Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title and see all button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'สินค้าทั้งหมด',
                            style: AppTextStyles.bodyBold().copyWith(
                              color: Colors.white,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'ดูทั้งหมด >',
                              style: AppTextStyles.body().copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Grid for products
              Obx(() {
                // ถ้า loading → โชว์วงกลมโหลด
                if (c.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                // ถ้าไม่มีสินค้า → โชว์ข้อความ
                if (c.products.isEmpty) {
                  return const Center(
                    child: Text(
                      'ไม่พบสินค้า',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  );
                }

                // ถ้ามีสินค้า → สร้าง GridView
                return Container(
                  color: Color(0xFF1A1A1E),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 คอลัมน์
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.7, // ปรับสัดส่วนการ์ด
                    ),
                    itemCount: c.products.length,
                    itemBuilder: (context, index) {
                      final item = c.products[index];
                      return Card(
                        color: Color(0xFF1A1A1E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: Colors.transparent),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFF0D0D0D), // สีพื้นหลัง
                                  border: GradientBoxBorder(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xffF9F295),
                                        Color(0xffE0AA3E),
                                        Color(0xffFAF398),
                                        Color(0xffE8AF55),
                                      ],
                                      stops: [0.0, 0.23, 0.72, 1.00],
                                    ),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    topRight: Radius.circular(8),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(8),
                                  ),
                                  child: Image.network(
                                    item['image'],
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF1A1A1E),
                                border: GradientBoxBorder(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xffF9F295),
                                      Color(0xffE0AA3E),
                                      Color(0xffFAF398),
                                      Color(0xffE8AF55),
                                    ],
                                    stops: [0.0, 0.23, 0.72, 1.00],
                                  ),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(8),
                                  bottomRight: Radius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      item['title'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.body().copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsGeometry.only(left: 8),
                                    child: Row(
                                      children: [
                                        GradientText(
                                          Text(
                                            "฿",
                                            style: AppTextStyles.semi()
                                                .copyWith(),
                                          ),
                                          colors: [
                                            Color(0xffF9F295),
                                            Color(0xffE0AA3E),
                                            Color(0xffFAF398),
                                            Color(0xffE8AF55),
                                          ],
                                          stops: [0.0, 0.23, 0.72, 1.00],
                                        ),
                                        GradientText(
                                          Text(
                                            "${item['price']}",
                                            style: AppTextStyles.semiBold()
                                                .copyWith(),
                                          ),
                                          colors: [
                                            Color(0xffF9F295),
                                            Color(0xffE0AA3E),
                                            Color(0xffFAF398),
                                            Color(0xffE8AF55),
                                          ],
                                          stops: [0.0, 0.23, 0.72, 1.00],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),

      // Bottom navigation bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFE0AA3E), width: 1)),
          color: Color(0xFF1A1A1E),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,

          backgroundColor: Color(0xFF1A1A1E),
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: AppTextStyles.semiBold().copyWith(
            color: Color(0xFFE0AA3E),
          ),
          unselectedLabelStyle: AppTextStyles.semi().copyWith(
            color: Colors.white,
          ),
          selectedItemColor: Color(0xFFE0AA3E),
          unselectedItemColor: Colors.white,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/home-fill.png',
                width: 24,
                height: 24,
              ),
              label: 'หน้าหลัก',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/cart.png',
                width: 24,
                height: 24,
              ),
              label: 'รถเข็น',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/images/box.png', width: 24, height: 24),
              label: 'สินค้า',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/profile.png',
                width: 24,
                height: 24,
              ),
              label: 'โปรไฟล์',
            ),
          ],
        ),
      ),
    );
  }
}
