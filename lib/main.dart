import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

final CounterProvider = StateNotifierProvider<Counter,int>((ref) {
  return Counter();
},);

class Counter extends StateNotifier<int> {
  Counter():super(0);
  int _counter = 0;

  void getCounter() async {
    final shaeredPref = await SharedPreferences.getInstance();
    _counter = shaeredPref.getInt('counter') ?? 0;
    state = _counter;
  }

  void incCounter() async {
    final shaeredPref = await SharedPreferences.getInstance();

    _counter = (shaeredPref.getInt('counter') ?? 0) + 1;
    shaeredPref.setInt('counter', _counter);
    state = _counter;
  }

  void clearCounter() async {
    final shaeredPref = await SharedPreferences.getInstance();
    shaeredPref.setInt('counter', 0);
    _counter = shaeredPref.getInt('counter') ?? 0;
    state = _counter;
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends ConsumerState<MyApp> {
@override
void initState() {
    // TODO: implement initState
    super.initState();
    ref.read(CounterProvider.notifier).getCounter();
  }
  @override
  Widget build(BuildContext context) {
    final counter = ref.watch(CounterProvider);
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$counter'),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ref.read(CounterProvider.notifier).incCounter();
                    },
                    child: Text('inc'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(CounterProvider.notifier).clearCounter();
                    },
                    child: Text('clear'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

