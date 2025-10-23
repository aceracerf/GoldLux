import 'package:flutter/material.dart';
import 'package:goldlux/utils/app_textstyles.dart';
import 'package:goldlux/view/widgets/cart_screen.dart';
import 'package:goldlux/view/widgets/home_screen.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:flutter_gradient_text/flutter_gradient_text.dart';
import 'package:gradient_icon/gradient_icon.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Handle navigation based on index
    switch (index) {
      case 0: // home icon index
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
        break;
      // Add more cases for other navigation items if needed
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D0D0D),
      appBar: AppBar(
        // remove back arrow
        automaticallyImplyLeading: false,

        backgroundColor: Color(0xFF0D0D0D),

        title: GradientText(
          Text('รถเข็น (2)', style: AppTextStyles.h3Bold().copyWith()),
          colors: [
            Color(0xffF9F295),
            Color(0xffE0AA3E),
            Color(0xffFAF398),
            Color(0xffE8AF55),
          ],
          stops: [0.0, 0.23, 0.72, 1.00],
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            height: 1.0,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xffF9F295),
                  Color(0xffE0AA3E),
                  Color(0xffFAF398),
                  Color(0xffE8AF55),
                ],
                stops: [0.0, 0.23, 0.72, 1.00],
              ),
            ),
          ),
        ),
      ),

      //body
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 16),
              width: double.infinity,
              height: 119,
              color: Color(0xFF1A1A1E),
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          child: Image.asset('assets/images/checkbox.png'),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 4),
                          width: 87,
                          height: 87,
                          color: Color(0xFF0D0D0D),
                          child: Image.asset(
                            'assets/images/product5.webp',
                            fit: BoxFit.cover,
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(left: 4),
                          width: 242,
                          height: 88,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'สร้อยคอซีดีโอ่ง',
                                    style: AppTextStyles.body().copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  Spacer(),
                                  Image.asset(
                                    'assets/images/bin.png',
                                    width: 20,
                                    height: 20,
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: 82,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xffF9F295),
                                        Color(0xffE0AA3E),
                                        Color(0xffFAF398),
                                        Color(0xffE8AF55),
                                      ],
                                      stops: [0.0, 0.23, 0.72, 1.00],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 4,
                                      top: 1,
                                      bottom: 1,
                                      right: 4,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          '1 บาท',
                                          style: AppTextStyles.semi().copyWith(
                                            color: Color(0xFF0D0D0D),
                                          ),
                                        ),
                                        Spacer(),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Spacer(),
                              Row(
                                children: [
                                  GradientText(
                                    Text(
                                      '฿',
                                      style: AppTextStyles.body().copyWith(),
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
                                      '50,000.00',
                                      style: AppTextStyles.bodyBold()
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
                                  Spacer(),
                                  Container(
                                    width: 107,
                                    height: 33,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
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
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Icon(
                                          Icons.remove,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        Text(
                                          '1',
                                          style: AppTextStyles.body().copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                        Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ],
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
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 16),
              width: double.infinity,
              height: 119,
              color: Color(0xFF1A1A1E),
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          child: Image.asset('assets/images/checkbox.png'),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 4),
                          width: 87,
                          height: 87,
                          color: Color(0xFF0D0D0D),
                          child: Image.asset(
                            'assets/images/product1.png',
                            fit: BoxFit.cover,
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(left: 4),
                          width: 242,
                          height: 88,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'จี้มะลิคู่ใจ',
                                    style: AppTextStyles.body().copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  Spacer(),
                                  Image.asset(
                                    'assets/images/bin.png',
                                    width: 20,
                                    height: 20,
                                  ),
                                ],
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: 82,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xffF9F295),
                                        Color(0xffE0AA3E),
                                        Color(0xffFAF398),
                                        Color(0xffE8AF55),
                                      ],
                                      stops: [0.0, 0.23, 0.72, 1.00],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 4,
                                      top: 1,
                                      bottom: 1,
                                      right: 4,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          '1 บาท',
                                          style: AppTextStyles.semi().copyWith(
                                            color: Color(0xFF0D0D0D),
                                          ),
                                        ),
                                        Spacer(),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Spacer(),
                              Row(
                                children: [
                                  GradientText(
                                    Text(
                                      '฿',
                                      style: AppTextStyles.body().copyWith(),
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
                                      '28,900.00',
                                      style: AppTextStyles.bodyBold()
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
                                  Spacer(),
                                  Container(
                                    width: 107,
                                    height: 33,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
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
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Icon(
                                          Icons.remove,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        Text(
                                          '1',
                                          style: AppTextStyles.body().copyWith(
                                            color: Colors.white,
                                          ),
                                        ),
                                        Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                      ],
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
                ],
              ),
            ),
            SizedBox(height: 333),
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 4),
                  width: 393,
                  height: 76,
                  color: Color(0xFF1A1A1E),
                ),

                Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: 16,
                    top: 18,
                    bottom: 18,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        child: Image.asset('assets/images/checkbox.png'),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'ทั้งหมด',
                        style: AppTextStyles.semi().copyWith(
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 38),
                      Text(
                        'ยอดรวม: ',
                        style: AppTextStyles.semi().copyWith(
                          color: Colors.white,
                        ),
                      ),
                      GradientText(
                        Text('฿', style: AppTextStyles.body().copyWith()),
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
                          '78,900.00',
                          style: AppTextStyles.bodyBold().copyWith(),
                        ),
                        colors: [
                          Color(0xffF9F295),
                          Color(0xffE0AA3E),
                          Color(0xffFAF398),
                          Color(0xffE8AF55),
                        ],
                        stops: [0.0, 0.23, 0.72, 1.00],
                      ),
                      Spacer(),
                      Container(
                        width: 96,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          gradient: LinearGradient(
                            colors: [
                              Color(0xffF9F295),
                              Color(0xffE0AA3E),
                              Color(0xffFAF398),
                              Color(0xffE8AF55),
                            ],
                            stops: [0.0, 0.23, 0.72, 1.00],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'ชำระเงิน (2)',
                            style: AppTextStyles.bodyBold().copyWith(
                              color: Color(0xFF0D0D0D),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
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
                'assets/images/home.png',
                width: 24,
                height: 24,
              ),
              label: 'หน้าหลัก',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                'assets/images/cart-fill.png',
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
