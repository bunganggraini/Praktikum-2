import 'package:flutter/material.dart';
import 'detail_page.dart';

class PesananPage extends StatelessWidget {
  const PesananPage({super.key});

  Widget pesananCard(
      BuildContext context,
      String image,
      String title,
      String price,
      ) {
    return GestureDetector(

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              image: image,
              title: title,
              isBooked: true,
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),

          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              offset: const Offset(2, 2),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(12),

              child: Image.asset(
                image,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              price,
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 18,
                ),

                SizedBox(width: 5),

                Text("Confirmed"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Pesanan Saya"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 0.78,

          children: [

            pesananCard(
              context,
              "assets/suit.jpg",
              "Suite Room",
              "\$100 / night",
            ),

            pesananCard(
              context,
              "assets/villa1.jpg",
              "Villa Room",
              "\$120 / night",
            ),

            pesananCard(
              context,
              "assets/villa2.jpg",
              "Villa 2 Room",
              "\$150 / night",
            ),

            pesananCard(
              context,
              "assets/villa3.jpg",
              "Villa 3 Room",
              "\$180 / night",
            ),
          ],
        ),
      ),
    );
  }
}