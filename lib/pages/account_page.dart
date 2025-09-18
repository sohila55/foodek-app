import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final personName = Text(
      'Tarek Ahmed',
      style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    );

    Widget Orders_and_Vouchers({required String name, required int number}) {
      return Column(
        children: [
          Text(
            name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Color.fromARGB(135, 3, 3, 3),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            number.toString(),
            style: TextStyle(
              fontSize: 30,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      );
    }

    Widget ListTiledTapped({
      required String title,
      required IconData icon,
      String? subtitle,
    }) {
      final size = MediaQuery.of(context).size;

      return ListTile(
        leading: Icon(
          icon,
          color: Theme.of(context).primaryColor,
          size: isLandScape ? size.height * 0.07 : size.height * 0.03,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Color.fromRGBO(59, 58, 58, 1),
          ),
        ),
        onTap: () => debugPrint('$title clicked!'),

        trailing: Icon(
          Icons.arrow_forward_ios,
          size: isLandScape ? size.height * 0.07 : size.height * 0.03,
          color: Colors.grey,
        ),
      );
    }

    Widget buildDivider() {
      return const Divider(thickness: 2, indent: 20, endIndent: 20);
    }

    Widget personPhoto(double height, double width) {
      return Container(
        height: height, //isLandScape ? size.height * 0.4 : size.height * 0.23,
        width: width, // isLandScape ? size.width * 0.25 : size.width * 0.4,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage('assets/images/tarek.jpeg'),

            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          if (isLandScape)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    personPhoto(size.height * 0.4, size.width * 0.25),

                    personName,
                  ],
                ),
                Column(
                  children: [
                    SizedBox(height: size.height * 0.1),
                    Orders_and_Vouchers(name: 'Orders', number: 15),
                    SizedBox(height: size.height * 0.05),
                    Orders_and_Vouchers(name: 'Vouchers', number: 10),
                  ],
                ),
              ],
            ),

          if (!isLandScape) ...[
            personPhoto(size.height * 0.23, size.width * 0.4),
            personName,

            SizedBox(height: size.height * 0.02),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Orders_and_Vouchers(name: 'Orders', number: 15),
                Orders_and_Vouchers(name: 'Vouchers', number: 10),
              ],
            ),
          ],

          SizedBox(height: size.height * 0.02),
          buildDivider(),
          ListTiledTapped(title: "Past Orders", icon: Icons.shopping_basket),
          buildDivider(),
          ListTiledTapped(title: "Past Vouchers", icon: Icons.wallet_giftcard),
          buildDivider(),
        ],
      ),
    );
  }
}
