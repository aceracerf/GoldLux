import 'package:get/get.dart';
import 'package:goldlux/view/widgets/cart_screen.dart';
import 'package:goldlux/view/widgets/home_screen.dart';
import 'package:goldlux/view/widgets/login_screen.dart';

class AppPages {
  static const initial = Routes.login;

  static final routes = [
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.home, page: () => HomeScreen()),
    GetPage(name: Routes.cart, page: () => CartScreen()),
  ];
}

class Routes {
  static const login = '/login';
  static const home = '/home';
  static const cart = '/cart';
}
