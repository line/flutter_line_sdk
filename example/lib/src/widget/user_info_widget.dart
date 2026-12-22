import 'package:flutter_line_sdk/flutter_line_sdk.dart';
import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class UserInfoWidget extends StatelessWidget {
  const UserInfoWidget({
    super.key,
    required this.userProfile,
    this.userEmail,
    required this.accessToken,
    required this.onSignOutPressed,
  });

  final UserProfile userProfile;
  final String? userEmail;
  final StoredAccessToken accessToken;
  final Function onSignOutPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          (userProfile.pictureUrl ?? "").isNotEmpty
              ? Image.network(userProfile.pictureUrl!, width: 200, height: 200)
              : const Icon(Icons.person),
          Text(
            userProfile.displayName,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (userEmail != null) Text(userEmail!),
          if (userProfile.statusMessage != null)
            Text(userProfile.statusMessage!),
          ElevatedButton(
            onPressed: () {
              onSignOutPressed.call();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              foregroundColor: textColor,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
