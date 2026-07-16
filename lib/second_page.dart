import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nested_list_gridview/gridview_list.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {

    final GridScrollList =
     List.generate(100,
      (index) => GridviewScrollItem(imageUrl: 
      'https://picsum.photos/seed/$index/300/300'),
      );

    
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              pinned: true,
              centerTitle: true,
              leadingWidth: 110,
               leading:
              Padding(
                padding: EdgeInsetsGeometry.only(left: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(CupertinoIcons.back,
                      color: CupertinoColors.systemBlue,
                      size: 28,
                      ),
                    ),
                    SizedBox(width: 2,),     
                    Text(
                      'Albums',
                      style: TextStyle(
                        color: CupertinoColors.systemBlue,
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                ),
                title: const Text(
                  'Photos',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              actions: const [
              Padding(padding: EdgeInsetsGeometry.only(right: 16),
              child: Center(
                child: Text('Select',
                style: TextStyle(
                  color: CupertinoColors.systemBlue,
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                ),),
              ),
              ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(padding: EdgeInsetsGeometry.fromLTRB(16, 3, 16, 12),
              child: Text(
                'All Photos',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold
                ),
              ),
              ),
            ),
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                return GridviewList(items: GridScrollList, index: index);
                },
                childCount: GridScrollList.length,
              ),
               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 1,
                mainAxisSpacing: 1,
               ),
               ),
          ],
        ),
        bottomNavigationBar: CupertinoTabBar(
          currentIndex: 2,
          activeColor:CupertinoColors.systemBlue ,
          inactiveColor: CupertinoColors.systemGrey,
          backgroundColor: Colors.white,
          items: const [
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.photo,size: 22,),label: 'Library'),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.heart_solid,size: 22),label: 'For You'),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.square_stack,size: 22),label: 'All Photos'),
            BottomNavigationBarItem(icon: Icon(CupertinoIcons.search,size: 22),label: 'Search'),
          ]
        ),
      )
      );
  }
}