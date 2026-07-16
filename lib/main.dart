

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nested_list_gridview/horizontal_list.dart';
import 'package:nested_list_gridview/second_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      // home: SecondPage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
 final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 int currentIndex =0;
 final List<String> pages =["Home page","Fvaourite Page","Map Page","Profile page"];

  
  @override
  Widget build(BuildContext context) {
    final horizontalScrollList1 =[
      HorizontalScrollItem(imageUrl: 'https://picsum.photos/seed/recents/300/300', title: 'Recent', num: 1248),
      HorizontalScrollItem(imageUrl: 'https://images.unsplash.com/photo-1703248187251-c897f32fe4ec?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8cGFuZGF8ZW58MHx8MHx8fDA%3D', title: 'Favorite', num: 156),
      HorizontalScrollItem(imageUrl: 'https://picsum.photos/seed/people/300/300', title: 'People', num: 42),
      HorizontalScrollItem(imageUrl: 'https://images.unsplash.com/photo-1582264665500-b3ae21f3f163?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDd8fHxlbnwwfHx8fHw%3D', title: 'Selfies', num: 89),
      HorizontalScrollItem(imageUrl: 'https://picsum.photos/seed/portraits/300/300', title:'Potraits', num: 74),
      HorizontalScrollItem(imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8Zm9vZHxlbnwwfHwwfHx8MA%3D%3D', title: 'Food', num: 128),

    ];
    
    final horizontalScrollList2 =[
      HorizontalScrollItem(imageUrl: 'https://plus.unsplash.com/premium_photo-1723759268182-1f4b435d81da?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDQ0fHx8ZW58MHx8fHx8', title: 'Flowers', num: 95),
      HorizontalScrollItem(imageUrl: 'https://picsum.photos/seed/mountains/300/300', title: 'Nature', num:212 ),
      HorizontalScrollItem(imageUrl: 'https://images.unsplash.com/photo-1554629947-334ff61d85dc?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8bW91bnRhaW5zfGVufDB8fDB8fHww', title: 'Mountains', num: 58),
      HorizontalScrollItem(imageUrl: 'https://plus.unsplash.com/premium_photo-1682629632657-4ac307921295?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8YmVhY2hlc3xlbnwwfHwwfHx8MA%3D%3D', title: 'Beaches', num: 67),
      HorizontalScrollItem(imageUrl: 'https://media.istockphoto.com/id/2230818168/photo/modern-glass-skyscrapers-in-business-district-cityscape.webp?a=1&b=1&s=612x612&w=0&k=20&c=S8gVZCyQx1TdYt1JtgGylafGzutyWE9UJzZTNUVlPZU=', title:'Buildings', num: 144),
      HorizontalScrollItem(imageUrl: 'https://images.unsplash.com/photo-1648221350871-e3ae3c8d0f58?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fGZhbWlseXxlbnwwfHwwfHx8MA%3D%3D', title: 'Family', num: 184),

    ];
    
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Padding(
        padding: EdgeInsets.only(top: 10),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Icon(CupertinoIcons.add,
            color: CupertinoColors.systemBlue,
            size: 30,),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color:Color(0xFFE5E5EA),
                shape: BoxShape.circle
              ),
              child: Icon(Icons.more_horiz,
              color: Colors.blue,
              size: 25,),
            )
          ],
        ),
        
        ),
    ),
     
      body: Column(
        
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 240),
            child: Text(
              "Albums",
              style: TextStyle(
                fontSize: 25,
                color: Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
         SizedBox(height: 10,),
         
             Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(
              height: 1,
              thickness: 0.5,
              color: CupertinoColors.separator,
            ),
          ),
          SizedBox(height: 5,),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20,left: 20),
                child: Text("My Albums",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                )),
              ),
      
              Padding(
                padding: const EdgeInsets.only(top: 10,right: 20),
                child: Text("See All",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: CupertinoColors.systemBlue
                ),),
              ),
      
             
            ],
          ),
      
          SizedBox(height: 10,),
           SizedBox(
            height: 210,
             child: Padding(
               padding: const EdgeInsets.only(left: 15),
               child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: horizontalScrollList1.length,
                    itemBuilder: (context, index) {
                     return HorizontalList(items: horizontalScrollList1,index: index);
                    },
                  ),
             ),
           ),
              SizedBox(height: 5,),
              SizedBox(
                height: 210,
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: horizontalScrollList2.length,
                    itemBuilder: (context, index) {
                     return HorizontalList(items: horizontalScrollList2,index: index);
                    },
                  ),
                ),
              ),
        ],
        
         
        
      ),
       bottomNavigationBar: SizedBox(
        height: 55,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          
          
          items:const[
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.photo_on_rectangle,size: 20,),label: "All Photos",),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.heart,size: 20,),label: "For You"),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.square_stack,size: 20,),label: "Albums"),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.search,size: 20,),label: "Search"),
          ],
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex =index;
            });
            if(index ==0){
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder:(context) => const SecondPage(),
                   ),
              );
            }
            
          },
          
          backgroundColor:Colors.white ,
          selectedItemColor: CupertinoColors.systemBlue,
          unselectedItemColor: CupertinoColors.systemGrey,
          selectedFontSize: 14,
          unselectedFontSize: 12,),
      ),
    

    );
  }
}
