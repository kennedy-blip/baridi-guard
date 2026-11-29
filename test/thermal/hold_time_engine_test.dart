import 'package:flutter_test/flutter_test.dart';
import 'package:baridi_guard/thermal/hold_time_engine.dart';
void main(){
 test('limit reached is a critical breach',(){final r=HoldTimeEngine.estimate(currentC:8,upperLimitC:8,ambientC:30,insulationFactor:2,doorOpeningsPerHour:0);expect(r.tier,RiskTier.criticalBreach);expect(r.hoursRemaining,0);});
 test('frequent door openings reduce estimated time',(){final a=HoldTimeEngine.estimate(currentC:4,upperLimitC:8,ambientC:30,insulationFactor:2,doorOpeningsPerHour:0);final b=HoldTimeEngine.estimate(currentC:4,upperLimitC:8,ambientC:30,insulationFactor:2,doorOpeningsPerHour:10);expect(b.hoursRemaining!,lessThan(a.hoursRemaining!));});
}
