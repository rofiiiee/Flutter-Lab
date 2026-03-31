import 'package:flutter/material.dart';

Widget buildHeader(String title) => Container(
      height: 230,
      width: double.infinity,
      decoration: const BoxDecoration(
          color: Colors.purple,
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
              radius: 35,
              backgroundColor: Colors.white,
              child: Icon(Icons.rocket_launch, size: 35, color: Colors.purple)),
          const SizedBox(height: 15),
          Align(
              alignment: Alignment.center,
              child: Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)))),
        ],
      ),
    );
