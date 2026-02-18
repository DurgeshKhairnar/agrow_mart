import 'package:agrow_fresh/Routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';




class BottomNavController extends GetxController {
  var currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}

class CustomBottomNav extends StatelessWidget {
  CustomBottomNav({super.key});

  // ✅ Get.put ऐवजी Get.find वापरा, कारण आपण main.dart मध्ये initialBinding वापरली आहे
  final BottomNavController controller = Get.find<BottomNavController>();

  final List<String> routes = [
    AppRoutes.home,
   AppRoutes.category,
    AppRoutes.myOrdersScreen,
    '/wholesaleDemo',
    AppRoutes.settings,
  ];

  @override
  Widget build(BuildContext context) {
    // तुमचा ब्रँड ग्रीन कलर
    const Color primaryGreen = Color.fromRGBO(128, 156, 26, 1);

    return Obx(
      () => BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        selectedItemColor: primaryGreen,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          controller.changeIndex(index);
          // पूर्ण स्टॅक क्लिअर करून नवीन पेजवर जाण्यासाठी
          Get.offAllNamed(routes[index]);
        },
        items: [
          _buildNavItem(Icons.home, 'Home', 0, primaryGreen),
          _buildNavItem(Icons.grid_view, 'Categories', 1, primaryGreen),
          _buildNavItem(Icons.receipt_long, 'Orders', 2, primaryGreen),
          _buildNavItem(Icons.store, 'Wholesale', 3, primaryGreen),
          _buildNavItem(Icons.settings, 'Settings', 4, primaryGreen),
        ],
      ),
    );
  }

  // ✅ कोड सुटसुटीत ठेवण्यासाठी हेल्प फंक्शन
  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index, Color activeColor) {
    return BottomNavigationBarItem(
      icon: Icon(
        icon,
        color: controller.currentIndex.value == index ? activeColor : Colors.grey,
      ),
      label: label,
    );
  }
}


// class BottomNavController extends GetxController {
//   var currentIndex = 0.obs;

//   void changeIndex(int index) {
//     currentIndex.value = index;
//   }
// }

// class CustomBottomNav extends StatelessWidget {
//   CustomBottomNav({super.key});

//   final BottomNavController controller = Get.put(BottomNavController());

//   final List<String> routes = [
//     '/home',
//     '/categoriesDemo',
//     '/ordersDemo',
//     '/wholesaleDemo',
//     '/settings',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     // तुमचा हिरवा रंग
//     const Color primaryGreen = Color.fromRGBO(128, 156, 26, 1);

//     return Obx(
//       () => BottomNavigationBar(
//         currentIndex: controller.currentIndex.value,
//         selectedItemColor: primaryGreen, 
//         unselectedItemColor: Colors.grey,
//         selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
//         showUnselectedLabels: true,
//         type: BottomNavigationBarType.fixed,
//         onTap: (index) {
//           controller.changeIndex(index);
//           Get.offAllNamed(routes[index]);
//         },
//         // 'const' काढले आहे जेणेकरून Obx आयकॉन्सचा रंग बदलू शकेल
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(
//               Icons.home,
//               color: controller.currentIndex.value == 0 ? primaryGreen : Colors.grey,
//             ),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(
//               Icons.grid_view,
//               color: controller.currentIndex.value == 1 ? primaryGreen : Colors.grey,
//             ),
//             label: 'Categories',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(
//               Icons.receipt_long,
//               color: controller.currentIndex.value == 2 ? primaryGreen : Colors.grey,
//             ),
//             label: 'Orders',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(
//               Icons.store,
//               color: controller.currentIndex.value == 3 ? primaryGreen : Colors.grey,
//             ),
//             label: 'Wholesale',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(
//               Icons.settings,
//               color: controller.currentIndex.value == 4 ? primaryGreen : Colors.grey,
//             ),
//             label: 'Settings',
//           ),
//         ],
//       ),
//     );
//   }
// }


// class BottomNavController extends GetxController {
//   var currentIndex = 0.obs;

//   void changeIndex(int index) {
//     currentIndex.value = index;
//   }
// }

// class CustomBottomNav extends StatelessWidget {
//   CustomBottomNav({super.key});

//   final BottomNavController controller = Get.put(BottomNavController());

//   final List<String> routes = [
//     '/home',
//     '/categoriesDemo',
//     '/ordersDemo',
//     '/wholesaleDemo',
//     '/settings',
//   ];  

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => BottomNavigationBar(
//         currentIndex: controller.currentIndex.value,
//         selectedItemColor: const Color.fromRGBO(128, 156, 26, 1),
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         onTap: (index) {
//           controller.changeIndex(index);
//           Get.offAllNamed(routes[index]);
//         },
//         items: const [
//           BottomNavigationBarItem(
//               icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.grid_view), label: 'Categories'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.receipt_long), label: 'Orders'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.store), label: 'Wholesale'),
//           BottomNavigationBarItem(
//               icon: Icon(Icons.settings), label: 'Settings'),
//         ],
//       ),
//     );
//   }
// }
