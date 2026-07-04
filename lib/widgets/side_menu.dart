import 'package:flutter/material.dart';
import 'package:justic_app/app/constants.dart';

// TODO: implement richer sidebar navigation once more screens exist.
class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      // Make the drawer background transparent so the gradient shows through.
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(gradient: linearGrad),
              child: const Text(
                'JusticApp',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text(
                'Item 1',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              title: const Text(
                'Item 2',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
