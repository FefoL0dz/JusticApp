import 'package:flutter/material.dart';
import 'package:justic_app/app/constants.dart';
import 'package:justic_app/models/docket_model.dart';

class DocketRow extends StatelessWidget {
  const DocketRow({super.key, required this.docket});

  final Docket docket;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.0,
      margin: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(30.0)),
        gradient: linearGrad,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.9),
            spreadRadius: 5,
            blurRadius: 8,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: CircleAvatar(
              radius: 35.0,
              backgroundColor: Colors.white24,
              child: Text(
                docket.sv.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22.0,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Súmula: ${docket.sv}',
                  style: const TextStyle(
                    fontSize: 20.0,
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  docket.description,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: const TextStyle(fontSize: 12.0, color: Colors.white70),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  docket.court,
                  style: const TextStyle(fontSize: 30.0, color: Colors.white70),
                ),
                const Text(
                  'tribunal',
                  style: TextStyle(fontSize: 14.0, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
