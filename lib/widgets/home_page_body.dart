import 'package:flutter/material.dart';
import 'package:justic_app/app/constants.dart';
import 'package:justic_app/models/docket_model.dart';

import 'docket_row.dart';
import 'header_with_seachbox.dart';

class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key, required this.dockets});

  final List<Docket> dockets;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return ListView.builder(
      itemCount: dockets.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWithSearchBox(size: size, dockets: dockets),
              const SizedBox(height: kDefaultPadding),
            ],
          );
        }

        return DocketRow(docket: dockets[index - 1]);
      },
    );
  }
}
