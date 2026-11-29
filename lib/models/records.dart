enum PowerState { gridOn, generator, outage }
class TemperatureRecord {
  TemperatureRecord({required this.id,required this.unit,required this.temperatureC,required this.power,required this.action,required this.createdAt});
  final String id,unit,action; final double temperatureC; final PowerState power; final DateTime createdAt;
  Map<String,dynamic> toJson()=>{'id':id,'unit':unit,'temperatureC':temperatureC,'power':power.name,'action':action,'createdAt':createdAt.toIso8601String()};
  factory TemperatureRecord.fromJson(Map<String,dynamic> j)=>TemperatureRecord(id:j['id'],unit:j['unit'],temperatureC:(j['temperatureC'] as num).toDouble(),power:PowerState.values.firstWhere((e)=>e.name==j['power'],orElse:()=>PowerState.gridOn),action:j['action']??'',createdAt:DateTime.parse(j['createdAt']));
}
class StockBatch {
  StockBatch({required this.id,required this.name,required this.lot,required this.unit,required this.expiry,required this.sensitivity,required this.quantity});
  final String id,name,lot,unit,sensitivity; final DateTime expiry; final int quantity;
  Map<String,dynamic> toJson()=>{'id':id,'name':name,'lot':lot,'unit':unit,'expiry':expiry.toIso8601String(),'sensitivity':sensitivity,'quantity':quantity};
  factory StockBatch.fromJson(Map<String,dynamic> j)=>StockBatch(id:j['id'],name:j['name'],lot:j['lot'],unit:j['unit'],expiry:DateTime.parse(j['expiry']),sensitivity:j['sensitivity'],quantity:j['quantity']);
}
