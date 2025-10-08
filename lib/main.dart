import 'package:flutter/material.dart';
import 'package:transfer/secendpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false);
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomepageState();
}

class _HomepageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _page = [HomePage()];

  final List<Map<String, dynamic>> mylist = [
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
    {
      "name": "Karim Mia",
      "date": "15 Mar 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+88.00",
    },
    {
      "name": "Alamin Sarkar",
      "date": "05 Jan 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+484.5",
    },
    {
      "name": "Rahim Uddin",
      "date": "10 Feb 2024",
      "image": "images/sakil_pic.jpeg",
      "amount": "+988.0",
    },
  ];

  MysnacBar(context, msg) {
    return ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg)));
  }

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
              padding: EdgeInsets.all(0),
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
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 19,
                  backgroundImage: AssetImage("images/sakil_pic.jpeg"),
                ),
                Expanded(
                  child: ListTile(
                    title: Text("Hello", style: TextStyle(fontSize: 12)),
                    subtitle: Text(
                      "Sakil Khan",
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ),
              ],
            ),
            // Muster card ===========================================
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Card(
                            elevation: 10,
                            child: Container(
                              alignment: Alignment.center,
                              height: 110,
                              decoration: BoxDecoration(
                                color: Color(0xFF1F1D47),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            top: 20,
                            left: 20,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),

                                Positioned(
                                  left: 20,
                                  child: Container(
                                    clipBehavior: Clip.none,
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      color: Colors.yellow,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),

                                //Muster Card=================================
                                Positioned(
                                  left: 60,
                                  top: 6,
                                  child: Text(
                                    "Muster Card",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),

                                //Card Number====================================
                                Positioned(
                                  left: 3,
                                  top: 35,
                                  child: Text(
                                    "Card Number",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),

                                //Card Number==========================
                                Positioned(
                                  left: 3,
                                  top: 50,
                                  child: Text(
                                    "8029 2049 4039 8089",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),

                                //Sakil khan================================
                                Positioned(
                                  left: 3,
                                  top: 70,
                                  child: Text(
                                    "Sakil Khan",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 5),

            //====================================================================
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      MysnacBar(context, "I am home");
                    },
                    child: Column(
                      children: [
                        Card(
                          elevation: 10,
                          shadowColor: Colors.grey,
                          child: Container(
                            alignment: Alignment.center,
                            height: 55,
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
                          height: 55,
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
                          height: 55,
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
                itemCount: mylist.length,
                itemBuilder: (context, index) {
                  final item = mylist[index];
                  return Card(
                    color: Colors.white,
                    margin: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    elevation: 8,
                    shadowColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SizedBox(
                      height: 60,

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
            MysnacBar(context, "I am home");
          }
          if (index == 1) {
            MysnacBar(context, "I am home");
          }
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Secondpage(data: mylist)),
            );
          }
          if (index == 3) {
            MysnacBar(context, "I am home");
          }
        },
      ),

      //===========================================
    );
  }
}
