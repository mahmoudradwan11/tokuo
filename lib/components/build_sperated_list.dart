import 'package:flutter/material.dart';
import 'package:tokuo/components/build_shared_ui_item.dart';
import 'package:tokuo/models/item.dart';

class BuildSperatedList extends StatelessWidget {
  const BuildSperatedList({super.key, required this.list});
  final List<ItemModel> list;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => BuildSharedUiItem(model: list[index]),
      separatorBuilder: (context, index) =>
          Container(height: 1, color: Colors.white, width: double.infinity),
      itemCount: list.length,
    );
  }
}
