
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShoppingList(),
    ),
  );
}

class ShoppingList extends StatelessWidget {
  const ShoppingList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6F9),

      appBar: AppBar(
        title: const Text(
          "Shopping List",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xff1E293B),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          productItem(Icons.phone_android, "Mobile Phone", "Rs. 45,000", "Electronics"),
          productItem(Icons.laptop, "Laptop", "Rs. 85,000", "Electronics"),
          productItem(Icons.headphones, "Headphones", "Rs. 2,500", "Accessories"),
          productItem(Icons.watch, "Wrist Watch", "Rs. 3,000", "Accessories"),
          productItem(Icons.shopping_bag, "Hand Bag", "Rs. 4,000", "Fashion"),
          productItem(Icons.checkroom, "T-Shirt", "Rs. 1,500", "Clothing"),
          productItem(Icons.sports_soccer, "Football", "Rs. 2,000", "Sports"),
          productItem(Icons.book, "Notebook", "Rs. 300", "Stationery"),
          productItem(Icons.chair, "Chair", "Rs. 5,000", "Furniture"),
          productItem(Icons.access_time, "Wall Clock", "Rs. 1,200", "Home"),

        ],
      ),
    );
  }

  Widget productItem(
      IconData icon, String name, String price, String category) {

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xffE8EEF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 32,
              color: const Color(0xff1E293B),
            ),
          ),

          const SizedBox(width: 15),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E293B),
                ),
              ),

              const SizedBox(height: 5),

              Text(
                price,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xff2563EB),
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Category: $category",
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
