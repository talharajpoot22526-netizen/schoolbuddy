import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          Container(
            child: SliverAppBar(
              expandedHeight: height * 0.3,
              floating: true,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                background: Container(
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("images/p.jpg"),
                          fit: BoxFit.cover)),
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.11,
                      ),
                      Container(
                        height: height * 0.22,
                        width: width,
                        child: Column(
                          children: [
                            Container(
                              height: height * 0.13,
                              width: width,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.05,
                                  ),
                                  Container(
                                    height: height * 0.1,
                                    width: width * 0.18,
                                    decoration: BoxDecoration(
                                        color: Colors.yellow,
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            image: AssetImage("images/qr.png"),
                                            fit: BoxFit.cover)),
                                  ),
                                  SizedBox(
                                    width: width * 0.03,
                                  ),
                                  Container(
                                    height: height * 0.1,
                                    width: width * 0.6,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: height * 0.03,
                                          width: width,
                                          child: Text(
                                            "SnapChat User",
                                            style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                        ),
                                        Container(
                                          height: height * 0.04,
                                          width: width * 0.6,
                                          child: Text(
                                            "snapchat_user",
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              height: height * 0.09,
                              width: width,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: width * 0.12,
                                  ),
                                  Container(
                                    height: height * 0.05,
                                    width: width * 0.35,
                                    decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(
                                          22,
                                        ),
                                        border: Border.all(
                                            width: 3, color: Colors.white)),
                                    child: Center(
                                        child: Text(
                                      "My Account",
                                      style: TextStyle(
                                          fontSize: 18, color: Colors.white),
                                    )),
                                  ),
                                  SizedBox(
                                    width: width * 0.05,
                                  ),
                                  Container(
                                    height: height * 0.05,
                                    width: width * 0.35,
                                    decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(
                                          22,
                                        ),
                                        border: Border.all(
                                            width: 3, color: Colors.white)),
                                    child: Center(
                                        child: Text(
                                      "Public Profile",
                                      style: TextStyle(
                                          fontSize: 18, color: Colors.white),
                                    )),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
              child: Container(
            height: height * 0.18,
            child: Column(
              children: [
                Container(
                  height: height * 0.07,
                  width: width,
                  child: Row(
                    children: [
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        height: height * 0.035,
                        width: width * 0.17,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                width: 2,
                                color: Color.fromARGB(255, 214, 214, 214))),
                        child: Center(
                            child: Text(
                          "Aug 20",
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        )),
                      ),
                      SizedBox(
                        width: width * 0.03,
                      ),
                      Container(
                        height: height * 0.035,
                        width: width * 0.2,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                width: 2,
                                color: Color.fromARGB(255, 214, 214, 214))),
                        child: Center(
                            child: Text(
                          "12,705",
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        )),
                      ),
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        height: height * 0.035,
                        width: width * 0.15,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                width: 2,
                                color: Color.fromARGB(255, 214, 214, 214))),
                        child: Center(
                            child: Text(
                          "LEO",
                          style: TextStyle(fontSize: 15, color: Colors.black),
                        )),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.005,
                ),
                Container(
                  height: height * 0.1,
                  width: width * 0.9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border:
                        Border.all(color: Color.fromARGB(255, 243, 221, 22)),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: width * 0.02,
                      ),
                      Container(
                        height: height * 0.07,
                        width: width * 0.13,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                                image: AssetImage("images/l.png"),
                                fit: BoxFit.cover)),
                      ),
                      SizedBox(
                        width: width * 0.02,
                      ),
                      Container(
                        height: height * 0.09,
                        width: width * 0.6,
                        child: Column(
                          children: [
                            Container(
                              height: height * 0.03,
                              width: width * 0.6,
                              child: Text(
                                "SnapChat +",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                            ),
                            Container(
                              height: height * 0.05,
                              width: width * 0.6,
                              child: Column(
                                children: [
                                  Container(
                                    child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          "Exclusive,experimental,and pre - release features.",
                                          style: TextStyle(
                                              fontSize: 15,
                                              color: Colors.black),
                                        )),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: width * 0.02,
                      ),
                      Container(
                        child: Icon(
                          Icons.arrow_forward_ios_sharp,
                          color: Color.fromARGB(255, 214, 214, 214),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )),
          SliverToBoxAdapter(
            child: Container(
              height: height * 0.53,
              child: Column(
                children: [
                  SizedBox(
                    height: height * 0.03,
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.9,
                    child: TextFormField(
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          color: Colors.black,
                        ),
                        hintText: "Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        filled: true,
                        suffixIcon: const Icon(
                          Icons.person_outline,
                          color: Colors.black,
                        ),
                      ),
                      obscureText: false,
                    ),
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.9,
                    child: TextFormField(
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          color: Colors.black,
                        ),
                        hintText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        filled: true,
                        suffixIcon: const Icon(
                          Icons.mail_lock_outlined,
                          color: Colors.black,
                        ),
                      ),
                      obscureText: false,
                    ),
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.9,
                    child: TextFormField(
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          color: Colors.black,
                        ),
                        hintText: "Phone",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        filled: true,
                        suffixIcon: const Icon(
                          Icons.phone_enabled_outlined,
                          color: Colors.black,
                        ),
                      ),
                      obscureText: false,
                    ),
                  ),
                  Container(
                    height: height * 0.1,
                    width: width * 0.9,
                    child: TextFormField(
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(
                          color: Colors.black,
                        ),
                        hintText: "Address",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        filled: true,
                        suffixIcon: const Icon(
                          Icons.home_outlined,
                          color: Colors.black,
                        ),
                      ),
                      obscureText: false,
                    ),
                  ),
                  SizedBox(
                    height: height * 0.03,
                  ),
                  Container(
                    height: height * 0.06,
                    width: width * 0.5,
                    decoration: BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(width: 2, color: Colors.black)),
                    child: Center(
                        child: Text(
                      "Update",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    )),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
              child: Container(
            height: height * 0.06,
            child: Row(
              children: [
                SizedBox(
                  width: width * 0.052,
                ),
                Container(
                  child: Text(
                    "Friends",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black),
                  ),
                )
              ],
            ),
          )),
          SliverToBoxAdapter(
              child: Container(
            height: height * 0.2,
            child: Column(
              children: [
                Container(
                  height: height * 0.07,
                  width: width * 0.9,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 235, 234, 234),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        child: Icon(
                          Icons.person_add_alt,
                          size: 30,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        child: Text(
                          "Add Friends",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                      ),
                      SizedBox(
                        width: width * 0.4,
                      ),
                      Container(
                        child: Icon(Icons.arrow_forward_ios_sharp,
                            color: Colors.black),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Container(
                  height: height * 0.07,
                  width: width * 0.9,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 235, 234, 234),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        child: Icon(
                          Icons.list,
                          color: Colors.black,
                          size: 30,
                        ),
                      ),
                      SizedBox(
                        width: width * 0.05,
                      ),
                      Container(
                        child: Text(
                          "My Friends",
                          style: TextStyle(fontSize: 20, color: Colors.black),
                        ),
                      ),
                      SizedBox(
                        width: width * 0.42,
                      ),
                      Container(
                        child: Icon(Icons.arrow_forward_ios_sharp,
                            color: Colors.black),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
