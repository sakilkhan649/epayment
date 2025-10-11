import 'package:flutter/material.dart';
import 'package:transfer/controller.dart';
import 'package:transfer/secendpage.dart';
import 'package:get/get.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomepageState();
}

class _HomepageState extends State<HomePage> {
  int _currentIndex = 0;

  Controller obj = Get.put(Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //AppBar--------------------------------------------------------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 30,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_none_outlined, size: 20),
          ),
        ],
      ),
      //Drawer_____________________________________________________________
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(1),
              child: UserAccountsDrawerHeader(
                accountName: Text(
                  "Md:Sakil Hossion",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                accountEmail: Text(
                  "mdsakilkhan649@gmail.com",
                  style: TextStyle(fontSize: 14),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("images/sakil_pic.jpeg"),
                ),
                decoration: BoxDecoration(color: Color(0xFF1F1D47)),
              ),
            ),
            ListTile(title: Text("Home", style: TextStyle(fontSize: 20))),
            ListTile(
              leading: Icon(Icons.settings, size: 20),
              title: Text("Settings", style: TextStyle(fontSize: 15)),
            ),
            ListTile(
              leading: Icon(Icons.credit_card, size: 20),
              title: Text("My Card", style: TextStyle(fontSize: 15)),
            ),
            ListTile(
              leading: Icon(Icons.manage_history_sharp, size: 20),
              title: Text("History", style: TextStyle(fontSize: 15)),
            ),
            ListTile(
              leading: Icon(Icons.person, size: 20),
              title: Text("Profile", style: TextStyle(fontSize: 15)),
            ),
          ],
        ),
      ),

      //=====================================
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 19,
                  backgroundImage: AssetImage("images/sakil_pic.jpeg"),
                ),
                SizedBox(width: 3),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hello", style: TextStyle(fontSize: 10)),
                    Text("Sakil khan", style: TextStyle(fontSize: 11)),
                  ],
                ),
              ],
            ),

            //Muster Card=============================================
            Card(
              elevation: 8,
              shadowColor: Colors.grey,
              child: Container(
                height: 135,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Color(0xFF1F1D47),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  //clipBehavior: Clip.none,
                  children: [
                    // ================== Mastercard Logo ==================
                    Positioned(
                      left: 15,
                      top: 20,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // 🔴 লাল গোল
                          Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.redAccent,
                            ),
                          ),
                          // 🟠 কমলা গোল (ওভারল্যাপ)
                          Positioned(
                            left: 20,
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    //=========================
                    // ================== Chip ==================
                    Positioned(
                      right: 15,
                      top: 20,
                      child: Container(
                        height: 25,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.amber[200],
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    //==========================
                    Positioned(
                      right: 10,
                      bottom: 60,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 12),
                        ),
                      ),
                    ),
                    //=====================================================
                    Positioned(
                      right: 60,
                      bottom: 50,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white12, width: 12),
                        ),
                      ),
                    ),

                    //===========================
                    Positioned(
                      left: -50,
                      top: 60,
                      child: Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white12,
                        ),
                      ),
                    ),

                    Positioned(
                      left: 70,
                      bottom: 90,
                      child: Text(
                        "Muster Card",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),

                    // ================== Card Number ==================
                    Positioned(
                      left: 15,
                      bottom: 63,
                      child: Text(
                        "Card Number",
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),

                    // ================== Card Holder ==================
                    Positioned(
                      left: 15,
                      bottom: 10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "8029 2049 4039 8089",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Sakil Khan",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    // ================== Expiry Date ==================
                    Positioned(
                      right: 15,
                      bottom: 10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Valid Thru",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                          Text(
                            "9/29  ",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    //===================================
                  ],
                ),
              ),
            ),

            //Muster card====================================================
            SizedBox(height: 5),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        Card(
                          elevation: 10,
                          shadowColor: Colors.grey,
                          child: Container(
                            alignment: Alignment.center,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                            child: Icon(
                              Icons.transform,
                              color: Color(0xFF1F1D47),
                              size: 30,
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Transfer",
                          style: TextStyle(color: Color(0xFF1F1D47)),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 15),
                //Request=================================================
                Expanded(
                  child: Column(
                    children: [
                      Card(
                        elevation: 10,
                        shadowColor: Colors.grey,
                        child: Container(
                          alignment: Alignment.center,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Icon(
                            Icons.credit_card,
                            color: Color(0xFF1F1D47),
                            size: 30,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Request",
                        style: TextStyle(color: Color(0xFF1F1D47)),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 15),
                //Send============================================
                Expanded(
                  child: Column(
                    children: [
                      Card(
                        elevation: 10,
                        shadowColor: Colors.grey,
                        child: Container(
                          alignment: Alignment.center,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Icon(
                            Icons.people,
                            color: Color(0xFF1F1D47),
                            size: 30,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text("Send", style: TextStyle(color: Color(0xFF1F1D47))),
                    ],
                  ),
                ),
                SizedBox(width: 15),
                //Voucher=======================================================
                Expanded(
                  child: Column(
                    children: [
                      Card(
                        elevation: 10,
                        shadowColor: Colors.grey,
                        child: Container(
                          alignment: Alignment.center,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Icon(
                            Icons.stars,
                            color: Color(0xFF1F1D47),
                            size: 30,
                          ),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Voucher",
                        style: TextStyle(color: Color(0xFF1F1D47)),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            //Recently Transaction===========================
            Row(
              children: [
                Expanded(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Recently Transaction",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "See all",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),

            //==============================================================================
            Expanded(
              child: ListView.builder(
                itemCount: obj.mylist.length,
                itemBuilder: (context, index) {
                  final item = obj.mylist[index];
                  return Card(
                    color: Colors.white,
                    // margin: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                    elevation: 8,
                    shadowColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 8),
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage(item["image"]),
                      ),
                      title: Text(
                        item["name"],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        item["date"],
                        style: TextStyle(fontSize: 10, color: Colors.black),
                      ),
                      trailing: Text(
                        item["amount"],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  );
                  //===========================================
                },
              ),
            ),
          ],
        ),
      ),
      //BottomNavigation-------------------------------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        backgroundColor: Color(0xFF1F1D47),
        selectedLabelStyle: TextStyle(fontSize: 10),
        unselectedLabelStyle: TextStyle(fontSize: 10),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 20),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card, size: 20),
            label: "My Card",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_history_sharp, size: 20),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 20),
            label: "Profile",
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Get.snackbar(
              "Hi",
              "I am home",
              backgroundColor: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            );
          }
          if (index == 1) {
            Get.snackbar(
              "Hi",
              "I am Card",
              backgroundColor: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            );
          }
          if (index == 2) {
            Get.to(Secondpage(data: obj.mylist));
          }
          if (index == 3) {
            Get.snackbar(
              "Hi",
              "I am profile",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.white,
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            );
          }
        },
      ),

      //===========================================
    );
  }
}
