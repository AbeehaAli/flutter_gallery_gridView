import 'package:flutter/cupertino.dart';

class GridviewScrollItem{
  String imageUrl;

  GridviewScrollItem({
    required this.imageUrl
  });
}

class GridviewList extends StatefulWidget {
   final List<GridviewScrollItem> items;
  final int index;
  const GridviewList({super.key,required this.items, required this.index});

  @override
  State<GridviewList> createState() => _GridviewListState();
}

class _GridviewListState extends State<GridviewList> {
  @override
  Widget build(BuildContext context) {
     final item =widget.items[widget.index];
    return Container(
     height: 100,
     width: 100,
     child: Image.network(item.imageUrl,
     fit: BoxFit.cover,),
    );
  }
}