import 'package:flutter/material.dart';
import 'profile_woramate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      themeMode: ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6750A4),
        scaffoldBackgroundColor: const Color(0xFFF7F2FA),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          margin: const EdgeInsets.all(16),
        ),
        dividerTheme: const DividerThemeData(thickness: 1),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
              ),
              child: ProfileCard(
                name: 'Woramate Aphiwungsokul',
                position: 'Computer Science, Silpakorn University',
                email: 'woramate00@gmail.com',
                phoneNumber: '0655498854',
                imageUrl: 'https://scontent.fbkk17-1.fna.fbcdn.net/v/t1.6435-9/83685651_845752569225036_2363948565199323136_n.jpg?_nc_cat=104&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=p6WvbuDr3FcQ7kNvwGuOmsy&_nc_oc=AdkHpSo1sdYoYmDPD-gBrzrdbYe8bxD3a5EG8yWzH81uKrCHfhjDnSPjmAMkTMy4K90&_nc_zt=23&_nc_ht=scontent.fbkk17-1.fna&_nc_gid=Tmbqv3SJd-HWR-pXZkk2BA&oh=00_AfcUAQEqT3bC8jzvuQgO6Yq7m-Vdc9eM3IdQM264CcSQpQ&oe=691A8B2E',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
