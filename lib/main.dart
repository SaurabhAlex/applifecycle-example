import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'audio_player.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  const MaterialApp(
      home: AppLifecycleExample(),
    );
  }
}

class AppLifecycleExample extends StatefulWidget {
  const AppLifecycleExample({super.key});

  @override
  _AppLifecycleExampleState createState() => _AppLifecycleExampleState();
}

class _AppLifecycleExampleState extends State<AppLifecycleExample>
    with WidgetsBindingObserver {
  String _lifecycleState = "AppLifecycleState: active";

  @override
  void initState() {
    super.initState();
    // Add the observer to monitor lifecycle changes
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Update the UI based on the app lifecycle state
    setState(() {
      switch (state) {
        case AppLifecycleState.resumed:
          _lifecycleState = "AppLifecycleState: resumed (app in foreground)";
          break;
        case AppLifecycleState.inactive:
          _lifecycleState =
              "AppLifecycleState: inactive (app is transitioning)";
          break;
        case AppLifecycleState.paused:
          _lifecycleState = "AppLifecycleState: paused (app in background)";
          break;
        case AppLifecycleState.detached:
          _lifecycleState = "AppLifecycleState: detached (app not in memory)";
          break;
        case AppLifecycleState.hidden:
        // TODO: Handle this case.
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    if (kDebugMode) {
      print("_lifecycleState :::::>>>>>    $_lifecycleState");
    }
    return Scaffold(
      appBar: AppBar(title: const Text('App Lifecycle Example')),
      body: Center(
        child: Text(
          _lifecycleState,
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
