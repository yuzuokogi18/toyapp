import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        // TOP BAR
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 24),
            Text(
              "Perfil",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // FOTO PERFIL
        ClipOval(
          child: Image.asset(
            'assets/images/perf.jpg',
            width: 110,
            height: 110,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Si falla perf.jpg, intentamos con perfec.png por si acaso
              return Image.asset(
                'assets/images/perfec.png',
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Si ambas fallan, mostramos un respaldo visual
                  return Container(
                    width: 110,
                    height: 110,
                    color: Colors.grey.shade200,
                    child: Icon(Icons.person, size: 50, color: Colors.grey.shade400),
                  );
                },
              );
            },
          ),
        ),

        const SizedBox(height: 16),
        Text(
          "Elena Gómez",
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "Entusiasta de Flutter y diseño UI/UX",
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Mexico City",
          style: textTheme.bodySmall?.copyWith(
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}