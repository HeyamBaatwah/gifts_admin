import 'package:flutter/material.dart';
import 'package:gift_admin/widgets/colors.dart';

class NavigationSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationSidebar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
          color: mainColor,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(30), bottomLeft: Radius.circular(30))
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.card_giftcard, color: Colors.white, size: 32),
                SizedBox(width: 10),
                Text(
                  'متجر الهدايا',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ],
            ),
          ),
          // عناصر القائمة
          Expanded(
            child: ListView(
              children: [
                _buildSidebarTile(Icons.dashboard_outlined, 'الرئيسية', 0),
                _buildSidebarTile(Icons.card_giftcard_outlined, 'المنتجات', 1),
                _buildSidebarTile(Icons.shopping_cart_outlined, 'الطلبات', 2),
                _buildSidebarTile(Icons.people_outline, 'العملاء', 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarTile(IconData icon, String title, int index) {
    final isSelected = selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
          color: isSelected? Color(0x40ffffff) : Colors.transparent,
          borderRadius: BorderRadius.circular(10)
      ),
      child: ListTile(
        onTap: () => onDestinationSelected(index),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        selected: isSelected,
        selectedTileColor: Colors.white,
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

