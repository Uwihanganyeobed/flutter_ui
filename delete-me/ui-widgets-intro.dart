import 'package:flutter/material.dart';

void main() {
  runApp(LayoutWidgets());
}

class LayoutWidgets extends StatelessWidget {
  LayoutWidgets({super.key});

  List names = ["Vargas", "Mayor", "Obed"];
  List navItems = ["Home", "About", "Contact"];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            bottom: const TabBar(
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.blue,
                indicatorWeight: 3,
                indicatorPadding: EdgeInsets.symmetric(horizontal: 16),
                labelStyle: TextStyle(fontWeight: FontWeight.bold),
                tabs: [
                  Tab(text: 'Home', icon: Icon(Icons.home)),
                  Tab(text: 'Search', icon: Icon(Icons.search)),
                  Tab(
                    text: 'Profile',
                    icon: Icon(Icons.person),
                  )
                ]),
            centerTitle: true,
            title: const Text(
              "Container/Row/Column",
              style: TextStyle(
                  decoration: TextDecoration.underline,
                  fontSize: 30,
                  color: Colors.green,
                  fontWeight: FontWeight.bold),
            ),
          ),
          drawer: const Drawer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Home'),
                Text('About'),
                Text('Shop'),
              ],
            ),
          ),
          backgroundColor: Colors.white,
          //   body:
          //   Stack(
          //     alignment: AlignmentDirectional.bottomCenter,
          //     fit: StackFit.loose,
          //     children: [
          //       Row(
          //         children: [
          //           Column(
          //             verticalDirection: VerticalDirection.down,
          //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //             // crossAxisAlignment: CrossAxisAlignment.stretch,
          //             children: [
          //               Container(
          //                 // width: 500,
          //                 padding: const EdgeInsets.all(20),
          //                 // transform: Matrix4.rotationZ(-0.15),
          //                 alignment: Alignment.center,
          //                 // constraints: const BoxConstraints.tightForFinite(width: 200),
          //                 height: 100,
          //                 decoration: const BoxDecoration(
          //                   shape: BoxShape.rectangle,
          //                   borderRadius: BorderRadius.all(Radius.circular(15)),
          //                   color: Colors.blue,
          //                 ),
          //                 // margin: const EdgeInsets.fromLTRB(10, 100, 10, 20),
          //                 child: const Text(
          //                   "Less Boring",
          //                   style: TextStyle(
          //                       color: Color.fromARGB(255, 31, 76, 225),
          //                       fontSize: 35),
          //                 ),
          //                 // transform: Matrix4.rotationZ(0.12),
          //               ),
          //               const SizedBox(
          //                 height: 50,
          //               ),
          //               Container(
          //                 // width: 500,
          //                 padding: const EdgeInsets.all(20),
          //                 // transform: Matrix4.rotationZ(-0.15),
          //                 alignment: Alignment.center,
          //                 // constraints: const BoxConstraints.tightForFinite(width: 200),
          //                 decoration: const BoxDecoration(
          //                   shape: BoxShape.rectangle,
          //                   borderRadius: BorderRadius.all(Radius.circular(15)),
          //                   color: Colors.blue,
          //                 ),
          //                 // margin: const EdgeInsets.fromLTRB(10, 250, 10, 250),
          //                 child: const Text(
          //                   "Less Boring",
          //                   style: TextStyle(
          //                       color: Color.fromARGB(255, 31, 76, 225),
          //                       fontSize: 35),
          //                 ),
          //                 // transform: Matrix4.rotationZ(0.12),
          //               ),
          //               Container(
          //                 // width: 500,
          //                 padding: const EdgeInsets.all(20),
          //                 // transform: Matrix4.rotationZ(-0.15),
          //                 alignment: Alignment.center,
          //                 // constraints: const BoxConstraints.tightForFinite(width: 200),
          //                 decoration: const BoxDecoration(
          //                   shape: BoxShape.rectangle,
          //                   borderRadius: BorderRadius.all(Radius.circular(15)),
          //                   color: Colors.blue,
          //                 ),
          //                 // margin: const EdgeInsets.fromLTRB(10, 250, 10, 250),
          //                 child: const Text(
          //                   "Less Boring",
          //                   style: TextStyle(
          //                       color: Color.fromARGB(255, 31, 76, 225),
          //                       fontSize: 35),
          //                 ),
          //                 // transform: Matrix4.rotationZ(0.12),
          //               ),
          //             ],
          //           ),
          //           Column(
          //             mainAxisAlignment: MainAxisAlignment.spaceAround,
          //             children: [
          //               ButtonTheme(
          //                   child: const Icon(
          //                 Icons.arrow_downward,
          //                 color: Colors.blue,
          //                 size: 100,
          //               )),
          //               ButtonTheme(
          //                   child: const Icon(
          //                 Icons.people,
          //                 color: Colors.blue,
          //                 size: 100,
          //               )),
          //               ButtonTheme(
          //                   child: const Icon(
          //                 Icons.person,
          //                 color: Colors.blue,
          //                 size: 100,
          //               ))
          //             ],
          //           )
          //         ],
          //       )
          //     ],
          //   ),
          // ),
          body: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Container(
                width: 500,
                height: 500,
                color: Colors.green,
                child: const TextField(
                    style: TextStyle(fontSize: 20, color: Colors.yellowAccent),
                    decoration: InputDecoration(
                      label: Icon(Icons.percent),
                      fillColor: Colors.red,
                      iconColor: Colors.black12,
                    )),
              ),
              Container(
                width: 500,
                height: 500,
                color: const Color.fromRGBO(244, 67, 54, 1),
                child: const Card(
                  margin: EdgeInsets.all(100),
                  color: Colors.purple,
                  child: Text(
                    "Hello",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              BottomNavigationBar(
                items: navItems
                    .map<BottomNavigationBarItem>(
                      (item) => BottomNavigationBarItem(
                        icon: const Icon(Icons.circle),
                        label: item,
                      ),
                    )
                    .toList(),
              ),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset(
                      'images/blog1.jpeg',
                      width: 100,
                      height: 100,
                    ),
                    Image.asset(
                      'images/blog2.jpeg',
                      width: 100,
                      height: 100,
                    ),
                    Image.asset(
                      'images/blog3.jpeg',
                      width: 100,
                      height: 100,
                    ),
                    const Image(
                      image: NetworkImage('https://i.imgur.com/Mgc11J9.png'),
                      width: 80,
                      height: 80,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            alignment: Alignment.center,
                            shadowColor: Colors.black,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding: const EdgeInsets.all(20),
                            backgroundColor: Colors.blueGrey,
                            foregroundColor: Colors.white),
                        onPressed: () {
                          print("My first Nick Name is ${names[0]}");
                        },
                        child: const Icon(Icons.send_time_extension)),
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Expanded(
                      flex: 1,
                      child: TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: Colors.lightGreen),
                          onPressed: () {
                            print("My Second Nick Name is ${names[1]}");
                          },
                          child: const Text("Get Me"))),
                  const SizedBox(
                    width: 30,
                  ),
                  Expanded(
                      flex: 1,
                      child: OutlinedButton(
                        onPressed: () {
                          print("My Third Nick Name is ${names[2]}");
                        },
                        child: const Icon(Icons.abc_rounded),
                      )),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
