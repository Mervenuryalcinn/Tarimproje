import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teknofest Proje',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const LoginPage(),
    );
  }
}

// -------------------------------------------
// LOGIN PAGE
// -------------------------------------------
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/girişfotosu.jpg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.5)),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Giriş Yap',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 30),
                  _buildTextField(label: 'E-posta'),
                  const SizedBox(height: 16),
                  _buildTextField(label: 'Şifre', obscure: true),
                  const SizedBox(height: 24),
                  _buildButton(
                    text: 'Giriş Yap',
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
                    },
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage()));
                    },
                    child: const Text('Hesabın yok mu? Kayıt Ol', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------
// REGISTER PAGE
// -------------------------------------------
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/girişfotosu.jpg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.5)),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Kayıt Ol',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 30),
                  _buildTextField(label: 'İsim Soyisim'),
                  const SizedBox(height: 16),
                  _buildTextField(label: 'E-posta'),
                  const SizedBox(height: 16),
                  _buildTextField(label: 'Şifre', obscure: true),
                  const SizedBox(height: 24),
                  _buildButton(
                    text: 'Kayıt Ol',
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------------------------------
// HOME PAGE
// -------------------------------------------


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String temperature = '';
  String weatherDescription = '';
  String city = 'İstanbul'; // Varsayılan şehir

  // OpenWeatherMap API Bağlantısı
  Future<void> fetchWeather() async {
    const String apiKey = '06950f4881716e0d37608a66e9fb1f23';  // API anahtarı
    const String apiUrl = 'https://api.openweathermap.org/data/2.5/weather';

    try {
      final response = await http.get(
        Uri.parse('$apiUrl?q=$city&appid=$apiKey&units=metric&lang=tr'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> weatherData = json.decode(response.body);
        setState(() {
          temperature = weatherData['main']['temp'].toString();
          weatherDescription = weatherData['weather'][0]['description'];
        });
      } else {
        setState(() {
          temperature = 'Veri alınamadı';
          weatherDescription = 'Bir hata oluştu';
        });
      }
    } catch (e) {
      setState(() {
        temperature = 'Veri alınamadı';
        weatherDescription = 'Bir hata oluştu';
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();  // Uygulama ilk açıldığında hava durumu verisini çekiyoruz
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBar(
              temperature: temperature,
              weatherDescription: weatherDescription,
            ),
            // Bu kısımda hava durumu bilgisini tekrar etmemeliyiz
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Hava Durumu: $city',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$temperature°C - $weatherDescription',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
            _buildDaysList(),
            const SizedBox(height: 20),
            _buildContent(),
          ],
        ),
      ),
      floatingActionButton: const CustomFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomBottomAppBar(),
    );
  }


  Widget _buildDaysList() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Chip(
              label: Text('${22 + index}'),
              backgroundColor: index == 3 ? Colors.green : Colors.green.shade100,
              labelStyle: TextStyle(color: index == 3 ? Colors.white : Colors.black),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildBlogCard(),
            const SizedBox(height: 20),
            _buildFeatureCards(),
          ],
        ),
      ),
    );
  }

  Widget _buildBlogCard() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(child: Text('Haftalık Blog Yazısı', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
    );
  }

  Widget _buildFeatureCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildSquareCard(),
        _buildSquareCard(),
      ],
    );
  }

  Widget _buildSquareCard() {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}


// -------------------------------------------
// TAKİP SİSTEMİ SAYFASI (GÜNCEL)
// -------------------------------------------
class TakipSistemiPage extends StatefulWidget {
  const TakipSistemiPage({super.key});

  @override
  State<TakipSistemiPage> createState() => _TakipSistemiPageState();
}

class _TakipSistemiPageState extends State<TakipSistemiPage> {
  String temperature = '';
  String weatherDescription = '';

  final List<Map<String, String>> plants = [
    {
      'name': 'Domates',
      'image': 'assets/domates.jpg',
      'info': 'Son işlem bilgisi',
    },
    {
      'name': 'Marul',
      'image': 'assets/marul.png',
      'info': 'Son işlem bilgisi',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      // WeatherService çağırıyoruz (bu kısımdaki WeatherService sizin kendi API'niz olabilir)
      final weatherData = await WeatherService().getCurrentWeather();
      setState(() {
        temperature = weatherData['main']['temp'].toString();
        weatherDescription = weatherData['weather'][0]['description'];
      });
    } catch (e) {
      setState(() {
        temperature = 'N/A';
        weatherDescription = 'Veri alınamadı';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // TopBar widget'ı için hava durumu bilgileri
            TopBar(
              showBackButton: true, // Geri butonunu göstermek için
              temperature: temperature, // Güncel hava durumu bilgisi
              weatherDescription: weatherDescription, // Hava durumu açıklaması
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView.builder(
                  itemCount: plants.length,
                  itemBuilder: (context, index) {
                    final plant = plants[index];
                    return Card(
                      color: Colors.green.shade50,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            plant['image']!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(
                          plant['name']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
                        ),
                        subtitle: Text(plant['info']!),
                        trailing: TextButton(
                          onPressed: () {},
                          child: const Text('Detaylar', style: TextStyle(color: Colors.green)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const CustomFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomBottomAppBar(),
    );
  }
}


// -------------------------------------------
// ORTAK WIDGETLAR
// -------------------------------------------
class TopBar extends StatelessWidget {
  final bool showBackButton;
  final String temperature;
  final String weatherDescription;

  const TopBar({super.key, this.showBackButton = false, required this.temperature, required this.weatherDescription});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (showBackButton) // Eğer back button istiyorsak
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    // Navigate directly to the HomePage
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
                  },
                ),
              const Icon(Icons.cloud, color: Colors.white),
              const SizedBox(width: 8),
              // Hava durumu bilgilerini buraya ekliyoruz
              Text(
                '$temperature°C - $weatherDescription',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.person, color: Colors.white),
            onSelected: (value) {
              // Seçilen menü item'ı ile işlem yapıyoruz
              if (value == 'Giriş Yap') {
                // Giriş yapma işlemi
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
              } else if (value == 'Çıkış Yap') {
                // Çıkış yapma işlemi
                print('Çıkış yapıldı');
              }
            },
            offset: const Offset(0, 8), // Menü öğelerinin ikonun hemen altında açılmasını sağlıyoruz
            elevation: 2, // Daha hafif bir gölge ekliyoruz
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: 'Giriş Yap',
                height: 35, // Menü öğelerini daha küçük yapıyoruz
                child: Row(
                  children: [
                    const Icon(Icons.login, color: Colors.green, size: 20), // Küçük ikon
                    const SizedBox(width: 8),
                    Text(
                      'Giriş Yap',
                      style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'Çıkış Yap',
                height: 35, // Menü öğelerini daha küçük yapıyoruz
                child: Row(
                  children: [
                    const Icon(Icons.logout, color: Colors.green, size: 20), // Küçük ikon
                    const SizedBox(width: 8),
                    Text(
                      'Çıkış Yap',
                      style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}





class WeatherService {
  final String apiKey = '06950f4881716e0d37608a66e9fb1f23';  // API anahtarını buraya yerleştirin
  final String apiUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl?q=Istanbul&appid=$apiKey&units=metric&lang=tr'));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Veri alınamadı');
      }
    } catch (e) {
      throw Exception('Hata oluştu: $e');
    }
  }
}

class CustomBottomAppBar extends StatelessWidget {
  const CustomBottomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.green,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildBottomIcon(context, Icons.calendar_today, const TakipSistemiPage()),
            _buildBottomIcon(context, Icons.menu_book, const KurulumSayfasi()),
            const SizedBox(width: 40),
            _buildBottomIcon(context, Icons.recycling, const FertilizerPage()),
            _buildBottomIcon(context, Icons.settings, const SettingsPage()),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomIcon(BuildContext context, IconData icon, Widget page) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }
}

class CustomFAB extends StatelessWidget {
  const CustomFAB({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: Colors.white,
      child: Image.asset('assets/logo.PNG', width: 40, height: 40),
    );
  }
}

// -------------------------------------------
// YARDIMCI WIDGETLAR
// -------------------------------------------
Widget _buildTextField({required String label, bool obscure = false}) {
  return TextField(
    obscureText: obscure,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.8),
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

Widget _buildButton({required String text, required VoidCallback onPressed}) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    onPressed: onPressed,
    child: Text(text, style: const TextStyle(fontSize: 18)),
  );
}

// -------------------------------------------
// DİĞER SAYFALAR
// -------------------------------------------

// WeatherService sınıfını buradan import et

class KurulumSayfasi extends StatefulWidget {
  const KurulumSayfasi({super.key});

  @override
  State<KurulumSayfasi> createState() => _KurulumSayfasiState();
}

class _KurulumSayfasiState extends State<KurulumSayfasi> {
  String temperature = '';
  String weatherDescription = '';

  final List<String> sistemler = [
    'NFT SİSTEM',
    'DWC SİSTEM',
    'AEROBONİK SİSTEM',
  ];

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    try {
      // WeatherService çağırıyoruz
      final weatherData = await WeatherService().getCurrentWeather();
      setState(() {
        temperature = weatherData['main']['temp'].toString();
        weatherDescription = weatherData['weather'][0]['description'];
      });
    } catch (e) {
      setState(() {
        temperature = 'N/A';
        weatherDescription = 'Veri alınamadı';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Geri butonunu TopBar ile uyumlu hale getirmek
            Padding(
              padding: const EdgeInsets.only(top: 10.0, left: 10.0),
              child: Row(
                children: [
                  Expanded(
                    child: TopBar(
                      showBackButton: true, // Geri butonunu göstermek için
                      temperature: temperature,
                      weatherDescription: weatherDescription,
                    ),
                  ),
                ],
              ),
            ),
            // ListView'u kaydırılabilir yapıyoruz
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView(
                  children: [
                    const Text(
                      'KURULUM VİDEOLARI',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Sistemlerin listesi
                    for (int i = 0; i < sistemler.length; i++)
                      Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 120,
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(60),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.play_circle_fill,
                                size: 50,
                                color: Colors.green,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sistemler[i],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const CustomFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomBottomAppBar(),
    );
  }
}

class FertilizerPage extends StatelessWidget {
  const FertilizerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gübre Yönetimi'),
        ),
        body: const Center(child: Text('Geri Dönüşüm Burada')),
        floatingActionButton: const CustomFAB(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: const CustomBottomAppBar(),
      ),
    );
  }
}


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar Yönetimi'),
      ),
      body: const Center(child: Text('Ayarlar Burada')),
      floatingActionButton: const CustomFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomBottomAppBar(),// Bottom bar
    );
  }
}