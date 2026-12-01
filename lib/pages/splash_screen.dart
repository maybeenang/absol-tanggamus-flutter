import 'package:absensitanggamus/styles/colors.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: AppColors.bgColor,
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.fingerprint_rounded, size: 72, color: AppColors.primaryColor),
      SizedBox(height: 12),
      Text('Ruang Presensi', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.primaryColor)),
      SizedBox(height: 6),
      Text('Ruang kerja tim Anda', style: TextStyle(color: AppColors.grayColor)),
    ])),
  );
}
