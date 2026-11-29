import 'package:flutter/material.dart';
enum GuardTheme { cryo, daylight, blackout }
class AppTheme {
 static ThemeData build(GuardTheme mode) {
  final dark=mode!=GuardTheme.daylight;
  final bg=mode==GuardTheme.daylight?const Color(0xFFEAF3F5):mode==GuardTheme.blackout?const Color(0xFF050607):const Color(0xFF081522);
  final accent=mode==GuardTheme.blackout?const Color(0xFFFFD166):const Color(0xFF62DCEB);
  return ThemeData(useMaterial3:true,brightness:dark?Brightness.dark:Brightness.light,scaffoldBackgroundColor:bg,colorScheme:ColorScheme.fromSeed(seedColor:accent,brightness:dark?Brightness.dark:Brightness.light),cardTheme:CardThemeData(color:dark?const Color(0xFF142638):Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(22),side:BorderSide(color:accent.withValues(alpha:.2)))));
 }
}
