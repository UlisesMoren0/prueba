import 'package:material_ui/material_ui.dart';

class AddProducts extends StatefulWidget {
  const new({super.key});

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {
  void onClose() {
    // Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: false,
        title: const Text(
          'Agregar productos',
          style: TextStyle(
            fontSize: 19,
            fontStyle: FontStyle.normal,
            fontWeight: FontWeight.w600,
            height: 28,
            letterSpacing: -0.3,
            color: Color(0xff313A45),
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.close), onPressed: onClose),
        ],
      ),
    );
  }
}
