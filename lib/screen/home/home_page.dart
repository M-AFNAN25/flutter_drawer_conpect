

import 'package:drawer_navigation/screen/home/home_screen.dart';
import 'package:drawer_navigation/screen/home/widget/item_submenus.dart';
import 'package:drawer_navigation/screen/profile_page/profile_page.dart';
import 'package:drawer_navigation/screen/setting/setting_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Widget> widgets=[
    HomeScreen(),
    ProfilePage(),
    SettingPage(),
  ];
  int currentIndex=0;
  GlobalKey<ScaffoldState> globalKey=GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: globalKey,
      appBar: AppBar(
        title:Text("Home Page"),
        centerTitle: true,
      ),
      body: widgets[currentIndex],
      drawer: Drawer(
        child: ListView(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 50),
              decoration: BoxDecoration(

                gradient: LinearGradient(colors: [
                  Colors.blue,Colors.indigo
                ])
              ),
              child:
              Column(
                children: [
                  CircleAvatar(
                    radius:45,
                    backgroundImage: AssetImage("assets/image/profile_oic.png"),

                  ),
                  SizedBox(height: 15,),
                  Text("Muhammad AFNAN",style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white
                  ),)
                ],
              ),
            ),
            ListTile(
              onTap: (){
                globalKey.currentState?.closeDrawer();
                //handle Home click here
                setState(() {
                  currentIndex=0;
                });

              },
              leading: Icon(CupertinoIcons.home,color: Colors.indigo,),
              title: Text("Home"),

            ),
            ExpansionTile(title:Text("Profile"),
            iconColor: Colors.black,
            leading: Icon(CupertinoIcons.person,color: Colors.indigo,),
              childrenPadding: EdgeInsets.only(left: 30,bottom: 10),
              children: [
                ItemSubmenus(title: "Change Password", onTap: (){
                  //handle change password here
                }),
                ItemSubmenus(title: "Change Email", onTap: () {
                  //handle change email here

                }),
                ItemSubmenus(title: "Delete Account", onTap: (){
                  //handle delete account here

                }),
              ],
            ),
            ExpansionTile(title:
            Text("Setting"),

              iconColor: Colors.black,
              leading: Icon(CupertinoIcons.settings_solid,color:Colors.indigo ,),
              childrenPadding: EdgeInsets.only(left: 30,bottom: 10),
              children: [
                ItemSubmenus(title: "Notification", onTap: (){
                  //handle Notification here
                }),
                ItemSubmenus(title: "Theme", onTap: () {
                  //handle theme change here

                }),
                ItemSubmenus(title: "App lock", onTap: (){
                  //handle delete account here

                }),
                ItemSubmenus(title: "Privacy", onTap: (){
                  //handle privacy here

                }),
              ],
            ),
            ListTile(
              onTap: (){
                //handle Home click here

              },
              leading: Icon(Icons.logout,color: Colors.indigo,),
              title: Text("Logout"),

            ),
          ],
        ),
      ),
        bottomNavigationBar:BottomNavigationBar(
          currentIndex: currentIndex,
          onTap:(value){
            setState(() {
              currentIndex=value;
            });
          },
          items: [
            BottomNavigationBarItem(
                icon:Icon(Icons.home),
                label: "Home",

            ),
            BottomNavigationBarItem(
                icon:Icon(CupertinoIcons.person),
                label: "Profile"
            ),
            BottomNavigationBarItem(
                icon:Icon(CupertinoIcons.settings_solid),
                label: "Setting"
            ),

          ],
        ),
    );

  }
}
