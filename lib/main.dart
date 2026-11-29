import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'models/records.dart';
import 'storage/local_store.dart';
import 'thermal/hold_time_engine.dart';
import 'theme/app_theme.dart';

void main() { WidgetsFlutterBinding.ensureInitialized(); runApp(const BaridiGuard()); }
class BaridiGuard extends StatefulWidget {const BaridiGuard({super.key});@override State<BaridiGuard> createState()=>_BaridiGuardState();}
class _BaridiGuardState extends State<BaridiGuard>{
 GuardTheme theme=GuardTheme.cryo; int tab=0; String role='Cold-Chain Officer';
 @override void initState(){super.initState();_restore();}
 Future<void> _restore()async{final p=await SharedPreferences.getInstance();if(mounted)setState((){theme=GuardTheme.values.firstWhere((e)=>e.name==(p.getString('theme')??'cryo'),orElse:()=>GuardTheme.cryo);role=p.getString('role')??role;});}
 Future<void> _saveTheme(GuardTheme v)async{setState(()=>theme=v);final p=await SharedPreferences.getInstance();await p.setString('theme',v.name);}
 Future<void> _saveRole(String v)async{setState(()=>role=v);final p=await SharedPreferences.getInstance();await p.setString('role',v);}
 @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'BaridiGuard',theme:AppTheme.build(theme),home:LayoutBuilder(builder:(context,c){final wide=c.maxWidth>850;final pages=[ThermalPage(),LogsPage(),StockPage(),SettingsPage(theme:theme,role:role,onTheme:_saveTheme,onRole:_saveRole)];return Scaffold(appBar:AppBar(title:const Text('❄ BARIDIGUARD',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:1.4)),actions:[Padding(padding:const EdgeInsets.all(12),child:Center(child:Text(role.toUpperCase(),style:const TextStyle(fontSize:10,fontWeight:FontWeight.bold))))]),body:Row(children:[if(wide)NavigationRail(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),labelType:NavigationRailLabelType.all,destinations:const [NavigationRailDestination(icon:Icon(Icons.thermostat),label:Text('Thermal Sim')),NavigationRailDestination(icon:Icon(Icons.history),label:Text('Temp Logs')),NavigationRailDestination(icon:Icon(Icons.inventory_2),label:Text('At-Risk Stock')),NavigationRailDestination(icon:Icon(Icons.settings),label:Text('Settings'))]),Expanded(child:AnimatedSwitcher(duration:const Duration(milliseconds:250),child:KeyedSubtree(key:ValueKey(tab),child:pages[tab])))]),bottomNavigationBar:wide?null:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const [NavigationDestination(icon:Icon(Icons.thermostat),label:'Thermal Sim'),NavigationDestination(icon:Icon(Icons.history),label:'Temp Logs'),NavigationDestination(icon:Icon(Icons.inventory_2),label:'Stock'),NavigationDestination(icon:Icon(Icons.settings),label:'Settings')]));}));
}
Widget panel(BuildContext c,Widget child)=>Container(width:double.infinity,padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Theme.of(c).cardTheme.color,borderRadius:BorderRadius.circular(22),border:Border.all(color:Theme.of(c).colorScheme.primary.withValues(alpha:.2))),child:child);
Widget pageTitle(String a,String b)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(a,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w800)),Text(b,style:TextStyle(color:Colors.grey.shade500))]);
part 'screens/thermal_sim_screen.dart';
part 'screens/temp_logs_screen.dart';
part 'screens/stock_triage_screen.dart';
part 'screens/settings_screen.dart';
