import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wallet_app_ui/components/my_button.dart';
import 'package:wallet_app_ui/components/my_card.dart';
import 'package:wallet_app_ui/components/my_list_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // page controller
  final _cardPageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {}, 
                icon: Icon(
                  Icons.home,
                  size: 30,
                  color: Colors.pink[200],
                ),
              ),
              IconButton(
                onPressed: () {}, 
                icon: Icon(
                  Icons.settings,
                  size: 30,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.pink,
        child: Icon(
          Icons.qr_code,
          color: Colors.white,
          size: 30,
        ),
      ),
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            // app bar header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  Text(
                    'My',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    ' Cards',
                    style: TextStyle(
                      fontSize: 28
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {}, 
                        icon: Icon(
                          Icons.add,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            //CARDS
            Container(
              height: 200,
              child: PageView(
                controller: _cardPageController,
                scrollDirection: Axis.horizontal,
                children: [
                  MyCard(
                    balanceTotal: '\$5250.20', 
                    cardNumber: '**** 3456', 
                    cardData: '10/24',
                    color: Colors.deepPurple,
                  ),
                  MyCard(
                    balanceTotal: '\$6000.35', 
                    cardNumber: '**** 7892', 
                    cardData: '12/25',
                    color: Colors.pink,
                  ),
                  MyCard(
                    color: Colors.indigo,
                    balanceTotal: '\$8000.55', 
                    cardNumber: '**** 9821', 
                    cardData: '11/27',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            SmoothPageIndicator(
              controller: _cardPageController, 
              count: 3,
              // effect: ExpandingDotsEffect(),
            ),
            SizedBox(height: 25),
            // 3 BUTTONS -> SEND, PAY + BILLS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //send button
                  MyButton(
                    image: 'assets/icons/send_money.png', 
                    title: 'Send',
                  ),
                  // pay button
                  MyButton(
                    image: 'assets/icons/credit_card.png', 
                    title: 'Pay',
                  ),
                  // bills button
                  MyButton(
                    image: 'assets/icons/bill.png', 
                    title: 'Bills',
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            // COLUMN -> STATS -> TRANSACTIONS
            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  // STATISTICS
                  MyListTile(
                    image: 'assets/icons/statistcis.png', 
                    title: 'Statistics', 
                    subTitle: 'Payment and Income',
                  ),
                  SizedBox(height: 20),
                  // TRANSACTION
                  MyListTile(
                    image: 'assets/icons/transfer.png', 
                    title: 'Transactions', 
                    subTitle: 'Transaction History'
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}