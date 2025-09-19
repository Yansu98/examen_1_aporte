import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Bienvenido a mi catalogo virtual",
      home: const PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Ingresamos el titulo que aparecera en la pantalla inicial de la Aplicación
            const Text(
              "Bienvenido a mi Catálogo Virtual",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              //creamos un boton para ingresar al catalogo
              child: const Text("Ingresar"),
              onPressed: () {
                Navigator.push(
                  context,
                  //derivamos a la pantalla del catalogo si se presiona el boton
                  MaterialPageRoute(builder: (context) => const PantallaCatalogo()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaCatalogo extends StatefulWidget {
  const PantallaCatalogo({super.key});

  @override
  State<PantallaCatalogo> createState() => _PantallaCatalogoState();
}

class _PantallaCatalogoState extends State<PantallaCatalogo> {
  String descripcionDama = "";
  String descripcionCaballero = "";
//mostramos por defecto la imagen de damas
  Future<void> cargarDescripcion(String archivo, bool esDama) async {
    String data = await rootBundle.loadString("assets/$archivo");
    setState(() {
      if (esDama) {
        descripcionDama = data;
      } else { //para poder dessplazar a la descripcion de caballeros
        descripcionCaballero = data;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,//definimos dos tabs
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Catálogo"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Damas"),
              Tab(text: "Caballeros"),//definimos las dos pestañas
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ---------- TAB DAMAS ----------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,//centramos la imagen de damas
              children: [
                Image.asset("assets/dama.png", height: 200),
                const SizedBox(height: 20),
                if (descripcionDama.isEmpty)
                ElevatedButton(
                  onPressed: () => cargarDescripcion("dama.txt", true),//una vez presionado el boton se cargara la descripcion de damas
                  child: const Text("Descripción"),//boton para cargar la descripcion de damas
                ),
                if (descripcionDama.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(descripcionDama, textAlign: TextAlign.center),
                  ),                  
              ],
            ),

            // ---------- TAB CABALLEROS ----------
            //mostramos por defecto la imagen que colocamos de caballeros
            Row(
              mainAxisAlignment: MainAxisAlignment.center,//centramos la imagen de caballeros
              children: [
                Image.asset("assets/caballero.png", height: 200),
                const SizedBox(height: 20),
                if (descripcionCaballero.isEmpty)
                ElevatedButton(//una vez presionado el boton se cargara la descripcion de caballeros
                  onPressed: () => cargarDescripcion("caballero.txt", false),
                  child: const Text("Descripción"),//boton para cargar la descripcion de caballeros
                ),
                if (descripcionCaballero.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(descripcionCaballero, textAlign: TextAlign.center),
                  ),
              ],
            ),
          ],
        ),
        //boton para regresar a la pantalla de inicio
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Ir a Inicio"),//boton para regresar a la pantalla de inicio
          ),
        ),
      ),
    );
  }
}
