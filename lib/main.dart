import 'package:flutter/material.dart';
import 'package:tech_case_9/l10n/app_localizations.dart';
import 'package:tech_case_9/screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text('Battery App', style: TextStyle(fontSize: 24)),
                  SizedBox(height: 32),
                  ElevatedButton(
                    style: ButtonStyle(
                      foregroundColor: const WidgetStatePropertyAll(
                        Colors.black,
                      ),
                      textStyle: const WidgetStatePropertyAll(
                        TextStyle(fontSize: 16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return Localizations.override(
                              context: context,
                              locale: Locale('en'),
                              child: HomeScreen(),
                            );
                          },
                        ),
                      );
                    },
                    child: Text('English'),
                  ),

                  ElevatedButton(
                    style: ButtonStyle(
                      foregroundColor: const WidgetStatePropertyAll(
                        Colors.black,
                      ),
                      textStyle: const WidgetStatePropertyAll(
                        TextStyle(fontSize: 16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return Localizations.override(
                              context: context,
                              locale: Locale('nl'),
                              child: HomeScreen(),
                            );
                          },
                        ),
                      );
                    },
                    child: Text('Dutch'),
                  ),

                  ElevatedButton(
                    style: ButtonStyle(
                      foregroundColor: const WidgetStatePropertyAll(
                        Colors.black,
                      ),
                      textStyle: const WidgetStatePropertyAll(
                        TextStyle(fontSize: 16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return Localizations.override(
                              context: context,
                              locale: Locale('ar'),
                              child: HomeScreen(),
                            );
                          },
                        ),
                      );
                    },
                    child: Text('Arabic'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
