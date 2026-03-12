import 'package:flutter/material.dart';

void main() {
  runApp(OlivosVerdesApp());
}

class OlivosVerdesApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TiendaFrutas(),
    );
  }
}

class TiendaFrutas extends StatelessWidget {
  final List<Map<String, String>> frutas = [
    {
      "nombre": "Manzana",
      "precio": "\$25",
      "imagen":
          "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/manzana.jpg"
    },
    {
      "nombre": "Plátano",
      "precio": "\$18",
      "imagen":
          "https://upload.wikimedia.org/wikipedia/commons/8/8a/Banana-Single.jpg"
    },
    {
      "nombre": "Cerezas",
      "precio": "\$30",
      "imagen":
          "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/cereza.jpg"
    },
    {
      "nombre": "Coco",
      "precio": "\$20",
      "imagen":
          "https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/coco.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            children: [

              /// ENCABEZADO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    "Olivos Verdes",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 26,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Row(
                    children: [
                      Icon(Icons.person_outline,
                          color: Colors.brown, size: 28),
                      SizedBox(width: 12),
                      Icon(Icons.menu, color: Colors.brown, size: 28),
                    ],
                  )
                ],
              ),

              SizedBox(height: 20),

              /// TITULO
              Center(
                child: Text(
                  "Menú Virtual",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.lime,
                  ),
                ),
              ),

              SizedBox(height: 25),

              /// GRID DE FRUTAS
              Expanded(
                child: GridView.builder(
                  itemCount: frutas.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.65,
                  ),
                  itemBuilder: (context, index) {
                    final fruta = frutas[index];

                    return Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 6,
                            color: Colors.black12,
                          )
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          /// IMAGEN
                          ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.network(
                              fruta["imagen"]!,
                              height: 120,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(height: 10),

                          /// NOMBRE
                          Text(
                            fruta["nombre"]!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[900],
                              fontSize: 16,
                            ),
                          ),

                          SizedBox(height: 4),

                          /// PRECIO
                          Text(
                            fruta["precio"]!,
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 14,
                            ),
                          ),

                          Spacer(),

                          /// BOTON
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.lime,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "Comprar",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}