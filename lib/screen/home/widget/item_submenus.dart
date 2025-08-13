


import 'package:flutter/material.dart';

class ItemSubmenus extends StatelessWidget {
  final String title;
  final Function onTap;
  const ItemSubmenus({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Container(
            height: 5 ,width: 5,
            decoration: BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle
            ),
          ),
          SizedBox(
            width: 5,
          ),
          Text(title,style: Theme.of(context).textTheme.bodySmall,)
        ],
      ),
    );
  }
}
