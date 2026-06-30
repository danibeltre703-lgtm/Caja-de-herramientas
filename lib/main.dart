import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Caja de Herramientas',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      body: Center(
        child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/caja.jpg',
                height: 200,
                    ),

                const SizedBox(height: 30),

                const Text(
                  'Caja de Herramientas',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  'Aplicación de utilidades utilizando APIs ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 40),

                ElevatedButton(
                    onPressed:(){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MenuPage(),
                        ),
                      );
                    },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(220, 60),
                ),

                child: const Text(
                  'ENTRAR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
                ),
              ],
            ),
        ),
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
const MenuPage({super.key});

@override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.blueGrey[900],
    appBar: AppBar(
      title: const Text('Menu Principal'),
      backgroundColor: Colors.blueGrey,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _botonMenu('Género', context, const GeneroPage()),
          _botonMenu('Edad', context, const EdadPage()),
          _botonMenu('Universidades', context, const UniversidadesPage()),
          _botonMenu('Clima RD', context, const ClimaPage()),
          _botonMenu('Pokémon', context, const PokemonPage()),
          _botonMenu('Noticias', context, const NoticiasPage()),
          _botonMenu('Acerca de', context, const AcercaDePage()),
        ],
      ),
    ),
  );
  }
  }

Widget _botonMenu(
    String texto,
    BuildContext context,
    Widget pagina,
    ) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => pagina,
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        minimumSize: const Size(250, 55),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
        ),
      ),
    ),
  );
}


class GeneroPage extends StatefulWidget {
  const GeneroPage({super.key});

  @override
  State<GeneroPage> createState() => _GeneroPageState();
}

class _GeneroPageState extends State<GeneroPage> {
  final TextEditingController nombreController =
  TextEditingController();

  String genero = '';
  Color fondo = Colors.white;

  Future<void> consultarGenero() async {
    final nombre = nombreController.text.trim();

    if (nombre.isEmpty) return;

    final url =
        'https://api.genderize.io/?name=$nombre';

    final respuesta =
    await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      setState(() {
        genero = datos['gender'] ?? 'Desconocido';

        if (genero == 'male') {
          fondo = Colors.blue.shade200;
        } else if (genero == 'female') {
          fondo = Colors.pink.shade200;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: const Text('Predicción de Género'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: consultarGenero,
              child: const Text('Consultar'),
            ),

            const SizedBox(height: 30),

            Text(
              genero.isEmpty
                  ? 'Ingrese un nombre'
                  : 'Resultado: $genero',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EdadPage extends StatefulWidget {
  const EdadPage({super.key});

  @override
  State<EdadPage> createState() => _EdadPageState();
}

class _EdadPageState extends State<EdadPage> {
  final TextEditingController nombreController = TextEditingController();

  int? edad;
  String estado = '';
  String imagen = '';

  Future<void> consultarEdad() async {
    final nombre = nombreController.text.trim();

    if (nombre.isEmpty) return;

    final url = 'https://api.agify.io/?name=$nombre';

    final respuesta = await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      final edadApi = datos['age'];

      setState(() {
        edad = edadApi;

        if (edadApi < 18) {
          estado = 'Joven';
          imagen = 'assets/Edad/Joven.jpg';
        } else if (edadApi < 60) {
          estado = 'Adulto';
          imagen = 'assets/Edad/Adulto.jpg';
        } else {
          estado = 'Anciano';
          imagen = 'assets/Edad/Anciano.jpg';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text('Predicción de Edad'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: consultarEdad,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text(
                'Consultar edad',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            if (edad != null) ...[
              Text(
                'Edad estimada: $edad años',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                estado,
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Image.asset(
                imagen,
                height: 220,
                fit: BoxFit.cover,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
class UniversidadesPage extends StatefulWidget {
  const UniversidadesPage({super.key});

  @override
  State<UniversidadesPage> createState() => _UniversidadesPageState();
}

class _UniversidadesPageState extends State<UniversidadesPage> {
  final TextEditingController paisController = TextEditingController();
  List universidades = [];
  Future<void> buscarUniversidades() async {
    final pais = paisController.text.trim();

    if (pais.isEmpty) return;

    final paisUrl = pais.replaceAll(' ', '+');
    final url = 'https://adamix.net/proxy.php?country=$paisUrl';

    final respuesta = await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      setState(() {
        universidades = datos;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text("Universidades"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: paisController,
              decoration: const InputDecoration(
                labelText: "País (en inglés)",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: buscarUniversidades,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text(
                "Buscar Universidades",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: universidades.length,
                itemBuilder: (context, index) {
                  final universidad = universidades[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            universidad["name"],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Dominio: ${universidad["domains"][0]}",
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Página: ${universidad["web_pages"][0]}",
                          ),

                          const SizedBox(height: 15),

                          ElevatedButton(
                            onPressed: () async {
                              final url = Uri.parse(universidad["web_pages"][0]);

                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                            ),
                            child: const Text(
                              "Visitar",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ClimaPage extends StatefulWidget {
  const ClimaPage({super.key});

  @override
  State<ClimaPage> createState() => _ClimaPageState();
}

class _ClimaPageState extends State<ClimaPage> {
  String temperatura = '';
  String viento = '';
  String estado = '';

  Future<void> consultarClima() async {
    final url =
        'https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true';

    final respuesta = await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      final clima = datos['current_weather'];

      setState(() {
        temperatura = '${clima['temperature']} °C';
        viento = '${clima['windspeed']} km/h';
        estado = obtenerEstadoClima(clima['weathercode']);
      });
    }
  }

  String obtenerEstadoClima(int codigo) {
    if (codigo == 0) return 'Cielo despejado';
    if (codigo == 1 || codigo == 2 || codigo == 3) return 'Parcialmente nublado';
    if (codigo == 45 || codigo == 48) return 'Neblina';
    if (codigo >= 51 && codigo <= 67) return 'Llovizna';
    if (codigo >= 80 && codigo <= 82) return 'Lluvia';
    if (codigo >= 95) return 'Tormenta';
    return 'Clima variable';
  }

  @override
  void initState() {
    super.initState();
    consultarClima();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text('Clima en RD'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: temperatura.isEmpty
            ? const CircularProgressIndicator(color: Colors.orange)
            : Card(
          margin: const EdgeInsets.all(25),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wb_sunny,
                  size: 80,
                  color: Colors.orange,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Santo Domingo, República Dominicana',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Temperatura: $temperatura',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  'Viento: $viento',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  'Estado: $estado',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  final TextEditingController pokemonController = TextEditingController();
  final AudioPlayer audioPlayer = AudioPlayer();

  String nombre = '';
  String imagen = '';
  String experiencia = '';
  String habilidades = '';
  String sonido = '';

  Future<void> buscarPokemon() async {
    final pokemon = pokemonController.text.trim().toLowerCase();

    if (pokemon.isEmpty) return;

    final url = 'https://pokeapi.co/api/v2/pokemon/$pokemon';
    final respuesta = await http.get(Uri.parse(url));

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      setState(() {
        nombre = datos['name'];
        imagen = datos['sprites']['front_default'];
        experiencia = datos['base_experience'].toString();

        habilidades = datos['abilities']
            .map((h) => h['ability']['name'])
            .join(', ');

        sonido = datos['cries']['latest'];
      });
    }
  }

  Future<void> reproducirSonido() async {
    if (sonido.isNotEmpty) {
      await audioPlayer.play(UrlSource(sonido));
    }
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    pokemonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text('Pokémon'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: pokemonController,
              decoration: const InputDecoration(
                labelText: 'Nombre del Pokémon',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: buscarPokemon,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text(
                'Buscar Pokémon',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 30),

            if (nombre.isNotEmpty) ...[
              Text(
                nombre.toUpperCase(),
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Image.network(
                imagen,
                height: 180,
              ),

              const SizedBox(height: 15),

              Text(
                'Experiencia base: $experiencia',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),

              const SizedBox(height: 10),

              Text(
                'Habilidades: $habilidades',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: reproducirSonido,
                icon: const Icon(Icons.volume_up, color: Colors.white),
                label: const Text(
                  'Reproducir sonido',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NoticiasPage extends StatefulWidget {
  const NoticiasPage({super.key});

  @override
  State<NoticiasPage> createState() => _NoticiasPageState();
}

class _NoticiasPageState extends State<NoticiasPage> {
  List noticias = [];

  @override
  void initState() {
    super.initState();
    cargarNoticias();
  }

  Future<void> cargarNoticias() async {
    final url = Uri.parse(
      'https://wptavern.com/wp-json/wp/v2/posts?per_page=3&_embed',
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      setState(() {
        noticias = jsonDecode(respuesta.body);
      });
    }
  }

  String limpiarHtml(String texto) {
    return texto.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text('Noticias WordPress'),
        backgroundColor: Colors.blueGrey,
      ),
      body: noticias.isEmpty
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: noticias.length,
        itemBuilder: (context, index) {
          final noticia = noticias[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 18),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WP Tavern',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    limpiarHtml(noticia['title']['rendered']),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    limpiarHtml(noticia['excerpt']['rendered']),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () async {
                      final url = Uri.parse(noticia['link']);

                      if (await canLaunchUrl(url)) {
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    child: const Text(
                      'Visitar',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class AcercaDePage extends StatelessWidget {
  const AcercaDePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text("Acerca de"),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [

            CircleAvatar(
              radius: 80,
              backgroundImage: const AssetImage("assets/foto.jpg"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Daniel Beltre",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Desarrollador Flutter",
              style: TextStyle(
                color: Colors.orange,
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    ListTile(
                      leading: const Icon(Icons.email),
                      title: const Text("Correo"),
                      subtitle: const Text(
                        "danielbeltre@gmail.com",
                      ),
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text("Teléfono"),
                      subtitle: const Text(
                        "+1 (829) 000-0000",
                      ),
                    ),

                    const Divider(),

                    ListTile(
                      leading: const Icon(Icons.code),
                      title: const Text("GitHub"),
                      subtitle: const Text(
                        "github.com/danibeltre",
                      ),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Gracias por visitar mi aplicación. "
                  "Si deseas contactarme para desarrollar aplicaciones móviles en Flutter, no dudes en escribirme.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 17,
              ),
            ),

          ],
        ),
      ),
    );
  }
}