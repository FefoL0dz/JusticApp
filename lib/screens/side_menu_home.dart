import 'package:flutter/material.dart';
import 'package:justic_app/models/docket_model.dart';
import 'package:justic_app/repositories/docket_repository.dart';
import 'package:justic_app/widgets/home_page_body.dart';
import 'package:justic_app/widgets/side_menu.dart';

import '../app/constants.dart';

class SideMenuHomeScreen extends StatefulWidget {
  const SideMenuHomeScreen({super.key});

  @override
  State<SideMenuHomeScreen> createState() => _SideMenuHomeScreenState();
}

class _SideMenuHomeScreenState extends State<SideMenuHomeScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey<ScaffoldState>();
  final DocketRepository _repository = const DocketRepository();
  late final Future<List<Docket>> _docketsFuture;

  @override
  void initState() {
    super.initState();
    _docketsFuture = _repository.fetchDockets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      appBar: AppBar(
        bottomOpacity: 0.0,
        elevation: 0.0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () => _key.currentState?.openDrawer(),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: linearGrad),
        ),
      ),
      drawer: const ClipRRect(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
        child: SideMenu(),
      ),
      body: FutureBuilder<List<Docket>>(
        future: _docketsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar súmulas.'));
          }
          final dockets = snapshot.data ?? const <Docket>[];
          return HomePageBody(dockets: dockets);
        },
      ),
    );
  }
}
