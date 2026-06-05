import 'package:flutter/material.dart';

import 'widgets/profile_banner.dart';
import 'widgets/profile_header.dart';
import 'widgets/stat_item.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 320,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [

                  // HEADER
                  const ProfileHeader(),

                  const SizedBox(height: 24),

                  // STATS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      StatItem(value: "128", label: "Posts"),
                      StatItem(value: "12.5k", label: "Seguidores"),
                      StatItem(value: "943", label: "Seguidos"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // BANNER
                  const ProfileBanner(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}