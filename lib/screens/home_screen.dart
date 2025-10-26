import 'package:flutter/material.dart';
import 'package:tech_case_9/l10n/app_localizations.dart';
import 'package:battery_plus/battery_plus.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var battery = Battery();
  int? batteryLevel;
  bool isCharging = false;

  @override
  void initState() {
    super.initState();

    battery.onBatteryStateChanged.listen((BatteryState state) async {
      final level = await battery.batteryLevel;
      final chargingState = state == BatteryState.charging;
      setState(() {
        batteryLevel = level;
        isCharging = chargingState;
      });
    });

    battery.batteryState.then((BatteryState state) async {
      final level = await battery.batteryLevel;
      final chargingState = state == BatteryState.charging;
      setState(() {
        batteryLevel = level;
        isCharging = chargingState;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget body;

    if (batteryLevel == null) {
      body = CircularProgressIndicator();
    } else {
      body = Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 32,
        children: [
          Text(l10n.batteryLevel, style: TextStyle(fontSize: 20)),
          Text('${batteryLevel}%', style: TextStyle(fontSize: 20)),
          Container(
            width: double.infinity,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).colorScheme.surface,
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: batteryLevel! / 100,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(
                  switch (batteryLevel!) {
                    <= 30 => Colors.red,
                    <= 50 => Colors.orange,
                    <= 100 => Colors.green,
                    _ => throw Exception('Unknown value'),
                  },
                ),
              ),
            ),
          ),
          if (isCharging)
            Text(
              l10n.timeTillFull((100 - batteryLevel!) * 2),
              style: TextStyle(fontSize: 16),
            )
          else
            Text(
              l10n.timeTillEmpty(batteryLevel! * 3),
              style: TextStyle(fontSize: 16),
            ),
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.home)),
      body: Padding(padding: const EdgeInsets.all(32), child: body),
    );
  }
}
