import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_line_sdk/flutter_line_sdk.dart';
import 'package:material_ui/material_ui.dart';

class APIPage extends StatefulWidget {
  const APIPage({super.key});

  @override
  State<StatefulWidget> createState() => _APIPageState();
}

class _APIPageState extends State<APIPage> {
  String? _result;
  String? _error;

  @override
  void initState() {
    super.initState();
    _result = '';
    _error = '';
  }

  void _setState(Map<String, dynamic>? data, PlatformException? error) {
    setState(() {
      if (data != null) {
        _result = json.encode(data);
      } else {
        _result = '';
      }

      if (error != null) {
        _error = 'Error Code: ${error.code}\nError Message: ${error.message}';
      } else {
        _error = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_APIItem> apis = _getAPIs();
    final bool isError = _error != '';

    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(16),
                color: const Color.fromARGB(30, 30, 30, 30),
                height: 200,
                child: SingleChildScrollView(
                  child: Text(
                    isError ? _error! : _result!,
                    style: TextStyle(
                      color: isError ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: ListView.separated(
            separatorBuilder: (BuildContext context, int index) =>
                const Divider(),
            itemCount: apis.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text(apis[index].name),
                onTap: () {
                  apis[index].run();
                },
              );
            },
          ),
        ),
      ],
    );
  }

  List<_APIItem> _getAPIs() {
    return <_APIItem>[
      _APIItem('Get Profile', () async {
        try {
          final UserProfile result = await LineSDK.instance.getProfile();
          _setState(result.data, null);
        } on PlatformException catch (e) {
          _setState(null, e);
        }
      }),
      _APIItem('Get Current AccessToken', () async {
        try {
          final StoredAccessToken? result =
              await LineSDK.instance.currentAccessToken;
          _setState(result?.data, null);
        } on PlatformException catch (e) {
          _setState(null, e);
        }
      }),
      _APIItem('Refresh Token', () async {
        try {
          final AccessToken result = await LineSDK.instance.refreshToken();
          _setState(result.data, null);
        } on PlatformException catch (e) {
          _setState(null, e);
        }
      }),
      _APIItem('Verify Access Token', () async {
        try {
          final AccessTokenVerifyResult result = await LineSDK.instance
              .verifyAccessToken();
          _setState(result.data, null);
        } on PlatformException catch (e) {
          _setState(null, e);
        }
      }),
      _APIItem('Official Account Friendship Status', () async {
        try {
          final BotFriendshipStatus result = await LineSDK.instance
              .getBotFriendshipStatus();
          _setState(result.data, null);
        } on PlatformException catch (e) {
          _setState(null, e);
        }
      }),
    ];
  }
}

class _APIItem {
  final String name;
  final Function run;

  _APIItem(this.name, this.run);
}
