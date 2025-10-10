import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Secondpage extends StatefulWidget {

  final List<Map<String, dynamic>> data;

  Secondpage({super.key, required this.data});

  @override
  State<Secondpage> createState() => _SecondpageState();
}

class _SecondpageState extends State<Secondpage> {

  int _isSelect = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("History"),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, size: 20),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              elevation: 10,
              shadowColor: Colors.grey,
              child: Container(
                height: 40,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: Row(
                  children: [
                    //All---------------------------------------------------------
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isSelect = 0;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 40,
                          width: MediaQuery.of(context).size.width / 4,
                          decoration: BoxDecoration(
                            color: _isSelect == 0
                                ? Color(0xFF1F1D47)
                                : Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(8),
                              topLeft: Radius.circular(8),
                            ),
                          ),
                          child: Text(
                            "All",
                            style: TextStyle(
                              color: _isSelect == 0
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),

                    //Send---------------------------------------------------
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isSelect = 1;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 40,
                          width: MediaQuery.of(context).size.width / 4,
                          color: _isSelect == 1
                              ? Color(0xFF1F1D47)
                              : Colors.white,
                          child: Text(
                            "Send",
                            style: TextStyle(
                              color: _isSelect == 1
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),

                    //Request-------------------------------------------------
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isSelect = 2;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 40,
                          width: MediaQuery.of(context).size.width / 4,
                          color: _isSelect == 2
                              ? Color(0xFF1F1D47)
                              : Colors.white,
                          child: Text(
                            "Request",
                            style: TextStyle(
                              color: _isSelect == 2
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),

                    //Transfer-------------------------
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isSelect = 3;
                          });
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 40,
                          width: MediaQuery.of(context).size.width / 4,
                          decoration: BoxDecoration(
                            color: _isSelect == 3
                                ? Color(0xFF1F1D47)
                                : Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(8),
                              topRight: Radius.circular(8),
                            ),
                          ),
                          child: Text(
                            "Transfer",
                            style: TextStyle(
                              color: _isSelect == 3
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                //CloseRow---------------------------------
              ),
            ),
            //------------------------------------------
            Row(
              children: [
                Expanded(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.all(8),
                    child: Text("Recently Transaction"),
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.all(8),
                    child: Text("See all"),
                  ),
                ),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: widget.data.length,
                itemBuilder: (context, index) {
                  final item = widget.data[index];
                  return Card(
                    color: Colors.white,
                    //margin: EdgeInsets.symmetric(vertical: 10),
                    elevation: 8,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(item["image"]),
                      ),
                      title: Text(item["name"]),
                      subtitle: Text(item["date"]),
                      trailing: Text(item["amount"]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
