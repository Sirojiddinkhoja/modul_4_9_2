import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isCreatorStudioOpen = true;
  bool _isProfessionalToolsOpen = false;
  bool _isSettingsOpen = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _profileHeader()
                  ,
                  SizedBox(height: 10),
                  Text(
                    "The Weeknd",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                  SizedBox(height: 10),
                  Text("@TheWeeknd • Profile"),
                  SizedBox(height: 10),
                  _profileFollowers()
                ],
              ),
            ),
            SizedBox(height: 50),
            ListTile(
              leading: Icon(Icons.alternate_email, color: Colors.blueAccent),
              title: Text("Twitter Blue",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 24),),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.chat_bubble_text),
              title: Text("Topics",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 24),),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.bookmark,),
              title: Text("Bookmarks",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 24),),
            ),
            ListTile(
              leading: Icon(Icons.list_alt_outlined),
              title: Text("Lists",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 24),),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 8),
              child: Divider(),
            ),
            ListTile(
              title: Text("Creator Studio",style: TextStyle(fontWeight: FontWeight.w800),
              ),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.keyboard_arrow_up,size: 24,color: Colors.blue,)),
            ),
            ListTile(
              leading: Icon(CupertinoIcons.bolt),
              title: Text("Moments",style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              title: Text("Professional Tools",style: TextStyle(fontWeight: FontWeight.w800),
              ),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.keyboard_arrow_down,size: 24)),
            ),
            ListTile(
              title: Text("Creator Studio",style: TextStyle(fontWeight: FontWeight.w800),
              ),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.keyboard_arrow_down,size: 24,)),
            ),
          ],
        ),
      ),
      body: Center(child: Text("Twitter")),
    );
  }
}

Widget _profileHeader(){
  return  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CircleAvatar(
        backgroundImage: NetworkImage(
          "https://static.independent.co.uk/s3fs-public/thumbnails/image/2020/03/20/11/the-weeknd.jpg",
        ),
        radius: 25,
      ),
      IconButton(
        onPressed: () {},
        icon: Icon(Icons.more_horiz_outlined),
      ),
    ],
  );
}
 Widget _profileFollowers(){
  return  Row(
    children: [
      Text(
        "250 ",
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      Text("Following  "),
      Text(
        "3 million ",
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      Text("Followers"),
    ],
  );
 }