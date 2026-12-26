import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {
  const new({
    super.key, 
    required this.image, 
    required this.title,
  });

  final String image;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // icon
        Container(
          padding: EdgeInsets.all(20),
          height: 90,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 40,
                spreadRadius: 10, 
              ),
            ],
          ),
          child: Center(
            child: Image.asset(
              image,
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        )
      ],
    );
  }
}