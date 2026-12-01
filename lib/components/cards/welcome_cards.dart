import 'package:absensitanggamus/entity/user_entity.dart';
import 'package:flutter/material.dart';
import 'package:absensitanggamus/styles/colors.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class WelcomeCard extends ConsumerWidget {
  const WelcomeCard({super.key, required this.data});

  final UserEntity data;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang,',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Text(
              data.nama.toString(),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black,
              ),
            ),
          ],
        ),
        const Spacer(),
        const CircleAvatar(
          radius: 20,
          backgroundColor: Color(0xFFE0E8F7),
          child: Icon(Icons.person_outline_rounded, color: AppColors.primaryColor),
        ),
      ],
    );
  }
}
