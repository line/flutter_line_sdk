import 'package:material_ui/material_ui.dart';

import 'screen/api_page.dart';
import 'screen/home_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.green,
        tabBarTheme: const TabBarThemeData(indicatorColor: Colors.white),
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('LINE SDK'),
            bottom: const TabBar(
              tabs: <Widget>[
                Tab(text: 'User'),
                Tab(text: 'API'),
              ],
              indicatorColor: null,
            ),
          ),
          body: const TabBarView(
            children: <Widget>[
              Center(child: HomePage()),
              Center(child: APIPage()),
            ],
          ),
        ),
      ),
    );
  }
}
