import 'package:flutter/material.dart';
import 'package:taskdesign/gen/l10n/app_localizations.dart';
import 'package:taskdesign/models/post_model.dart';
import 'package:taskdesign/service/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<Weather> _weatherFuture;
  final TextEditingController _cityController = TextEditingController(
    text: 'Cairo',
  );

  @override
  void initState() {
    super.initState();
    _weatherFuture = _apiService.fetchWeather(_cityController.text);
  }

  void _searchCity() {
    if (_cityController.text.isNotEmpty) {
      setState(() {
        _weatherFuture = _apiService.fetchWeather(_cityController.text);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: _cityController,
              decoration: InputDecoration(
                hintText: l10n.searchCity,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _searchCity,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => _searchCity(),
            ),
            const SizedBox(height: 20),

            // Weather Display
            Expanded(
              child: FutureBuilder<Weather>(
                future: _weatherFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 10),
                          Text(l10n.loading),
                        ],
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        '${l10n.error}: ${snapshot.error}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  } else if (snapshot.hasData) {
                    final weather = snapshot.data!;
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            weather.cityName,
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${weather.temperature.toStringAsFixed(1)}${l10n.celsius}',
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                          Text(
                            weather.description.toUpperCase(),
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: Colors.grey),
                          ),
                          const SizedBox(height: 20),
                          Image.network(
                            'https://openweathermap.org/img/wn/${weather.icon}@2x.png',
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.wb_sunny,
                                  size: 100,
                                  color: Colors.orange,
                                ),
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildWeatherDetail(
                                Icons.water_drop,
                                l10n.humidity,
                                '${weather.humidity}%',
                              ),
                              _buildWeatherDetail(
                                Icons.air,
                                l10n.windSpeed,
                                '${weather.windSpeed} m/s',
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Center(child: Text(l10n.noData));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, size: 30),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }
}
