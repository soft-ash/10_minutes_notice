import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand palette from brief
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoft = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  // Light surfaces
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightReadSurface = Color(0xFFF4F7F9);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightMutedText = Color(0xFF64748B);
  static const Color lightErrorSoft = Color(0xFFFDECEC);
  static const Color lightSkeleton = Color(0xFFE2E8F0);
  static const Color lightSkeletonHighlight = Color(0xFFF1F5F9);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF0B151B);
  static const Color darkSurface = Color(0xFF12232D);
  static const Color darkReadSurface = Color(0xFF0E1B23);
  static const Color darkBorder = Color(0xFF1F3644);
  static const Color darkText = Color(0xFFEAF4F8);
  static const Color darkMutedText = Color(0xFF8CA5B5);
  static const Color darkPrimarySoft = Color(0xFF103744);
  static const Color darkErrorSoft = Color(0xFF3A1D21);
  static const Color darkSkeleton = Color(0xFF1A2F3C);
  static const Color darkSkeletonHighlight = Color(0xFF233E4E);

  // Snackbar
  static const Color snackbarBg = Color(0xFF1E293B);
  static const Color snackbarAction = Color(0xFF38BDF8);
}
