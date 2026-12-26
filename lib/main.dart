import 'package:material_ui/material_ui.dart';
import 'package:wallet_app_ui/pages/home_page.dart';

void main() {
  runApp(const WalletAppUi());
}

class WalletAppUi extends StatelessWidget {
  const WalletAppUi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}