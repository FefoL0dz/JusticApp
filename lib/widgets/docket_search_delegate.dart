import 'package:flutter/material.dart';
import 'package:justic_app/models/docket_model.dart';

/// Searches the loaded dockets by number, description text, and tags.
class DocketSearchDelegate extends SearchDelegate<Docket?> {
  DocketSearchDelegate(this.dockets);

  final List<Docket> dockets;

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_arrow,
        progress: transitionAnimation,
      ),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildMatches();

  @override
  Widget buildSuggestions(BuildContext context) => _buildMatches();

  Widget _buildMatches() {
    final normalizedQuery = query.trim().toLowerCase();
    final matches = normalizedQuery.isEmpty
        ? dockets
        : dockets.where((docket) {
            final searchable = [
              docket.sv.toString(),
              docket.description,
              ...docket.tags,
            ].join(' ').toLowerCase();
            return searchable.contains(normalizedQuery);
          }).toList(growable: false);

    if (matches.isEmpty) {
      return const Center(child: Text('Nenhuma súmula encontrada.'));
    }

    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final docket = matches[index];
        return ListTile(
          leading: const Icon(Icons.description_outlined),
          title: Text('Súmula ${docket.sv}'),
          subtitle: Text(
            docket.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => close(context, docket),
        );
      },
    );
  }
}
