import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/records.dart';
class LocalStore {
  static const logsKey='bg.logs.v1', stockKey='bg.stock.v1';
  static Future<List<TemperatureRecord>> logs() async {final p=await SharedPreferences.getInstance();try{return ((jsonDecode(p.getString(logsKey)??'[]')) as List).map((e)=>TemperatureRecord.fromJson(Map<String,dynamic>.from(e))).toList();}catch(_){return [];}}
  static Future<void> addLog(TemperatureRecord r) async {final all=await logs();all.insert(0,r);final p=await SharedPreferences.getInstance();await p.setString(logsKey,jsonEncode(all.map((e)=>e.toJson()).toList()));}
  static Future<List<StockBatch>> stock() async {final p=await SharedPreferences.getInstance();try{return ((jsonDecode(p.getString(stockKey)??'[]')) as List).map((e)=>StockBatch.fromJson(Map<String,dynamic>.from(e))).toList();}catch(_){return [];}}
  static Future<void> addStock(StockBatch r) async {final all=await stock();all.insert(0,r);final p=await SharedPreferences.getInstance();await p.setString(stockKey,jsonEncode(all.map((e)=>e.toJson()).toList()));}
  static Future<int> storageChars() async {final p=await SharedPreferences.getInstance();return (p.getString(logsKey)?.length??0)+(p.getString(stockKey)?.length??0);}
}
