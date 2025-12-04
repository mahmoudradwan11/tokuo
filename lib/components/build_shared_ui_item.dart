import 'package:flutter/material.dart';
import 'package:tokuo/models/item.dart';

class BuildSharedUiItem extends StatelessWidget {
  const BuildSharedUiItem({super.key, required this.model});
  final ItemModel model;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      height: 100,
      width: double.infinity,
      child: Row(
        children: [
          if (model.image != null)
            Container(
              width: 100,
              height: 120,
              color: Colors.white,
              child: Image.asset(model.image!),
            ),
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.enName),
                  Text(
                    model.jpName,
                    style: TextStyle(fontSize: 20),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              onPressed: () async {
                model.playItemSound();
              },
              icon: Icon(Icons.play_arrow),
              color: Colors.white,
              iconSize: 30,
            ),
          ),
        ],
      ),
    );
  }
}
