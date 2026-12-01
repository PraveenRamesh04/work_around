import '../keys/test_keys.dart';
import '../ui.dart';

import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.title});

  final String? title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final appState = context.appState;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.strings.apr),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const AppText(
              'You have pushed the button this many times:',
            ),
            Text(
              '${appState.count}',
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          FloatingActionButton(
            key: TestKeys.instance.homePageKeys.increment,
            onPressed: () {
              context.appViewModel.increment();
            },
            tooltip: 'Increment',
            child: const AppIcon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () => GoRouter.of(context).go('/profile/1'),
            tooltip: 'Profile Page',
            child: const AppIcon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
