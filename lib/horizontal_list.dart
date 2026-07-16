import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HorizontalScrollItem {
    String imageUrl;
    String title;
    int num;

    HorizontalScrollItem({
      required this.imageUrl,
      required this.title,
      required this.num
    
    });
}

class HorizontalList extends StatefulWidget {
  final List<HorizontalScrollItem> items;
  final int index;
  const HorizontalList({super.key,required this.items,required this.index});

  @override
  State<HorizontalList> createState() => _HorizontalListState();
}

class _HorizontalListState extends State<HorizontalList> {
  @override
  Widget build(BuildContext context) {
    final item =widget.items[widget.index];
    return Container(
      width: 150,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: SizedBox(
              width: 150,
              height: 150,
              child: Image.network(item.imageUrl,
              fit: BoxFit.cover,
              ),
            ), 
          ),
        
     const SizedBox(height: 4),
             
    Text(
    item.title,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    // style: TextStyle(
    //   color: Colors.black,
    //   fontSize: 15,
    //   fontWeight: FontWeight.w500,
    // ),
    ),
    
    // SizedBox(height: 2,),
    Text(
    '${item.num}',
    style: TextStyle(
      color: CupertinoColors.systemGrey,
      
    ),
    ),
            ],
          ),
    );
    }
}