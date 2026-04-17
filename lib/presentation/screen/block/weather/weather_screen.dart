import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather/domain/param/weather_ui_model.dart';
import 'package:weather/presentation/screen/block/weather/weather_bloc.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherInitial) {
            _checkPermissionAndInit(context);
            return _buildLoading();
          }
          if (state is WeatherLoading) return _buildLoading();
          if (state is WeatherSuccess) return _WeatherPremiumView(data: state.uiModel);
          if (state is WeatherFail) return _buildError(context, state.message);
          return const SizedBox();
        },
      ),
    );
  }

  void _checkPermissionAndInit(BuildContext context) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) permission = await Geolocator.requestPermission();
    if (context.mounted) {
      context.read<WeatherBloc>().add(
          permission == LocationPermission.always || permission == LocationPermission.whileInUse
              ? GetWeatherByLocation()
              : GetWeatherByCity("Toshkent"));
    }
  }

  Widget _buildLoading() => Container(
    color: const Color(0xFF0F172A),
    child: const Center(child: CircularProgressIndicator(color: Colors.cyanAccent)),
  );

  Widget _buildError(BuildContext context, String msg) => Container(
    color: const Color(0xFF0F172A),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_off_rounded, color: Colors.white24, size: 60),
          const SizedBox(height: 16),
          Text(msg, style: const TextStyle(color: Colors.white70)),
          TextButton(onPressed: () => context.read<WeatherBloc>().add(GetWeatherByLocation()), child: const Text("Retry")),
        ],
      ),
    ),
  );
}

class _WeatherPremiumView extends StatelessWidget {
  final WeatherUIModel data;
  const _WeatherPremiumView({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A),
      ),
      child: Stack(
        children: [
          Positioned(top: -100, right: -50, child: _backgroundGlow(const Color(0xFF1E40AF))),
          Positioned(bottom: -50, left: -50, child: _backgroundGlow(const Color(0xFF312E81))),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 15),
                _buildHeader(context),
                const Spacer(),
                _buildWeatherMain(),
                const Spacer(),
                _buildModernGlassCard(),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _backgroundGlow(Color color) => Container(
    width: 300,
    height: 300,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 150, spreadRadius: 50)],
    ),
  );

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(data.cityName, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
              const Text("Uzbekistan", style: TextStyle(color: Colors.cyanAccent, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2)),
            ],
          ),
          _circleIconButton(Icons.grid_view_rounded, () => _showCityPicker(context)),
        ],
      ),
    );
  }

  Widget _buildWeatherMain() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.white.withValues(alpha: 0.05), blurRadius: 80, spreadRadius: 10)],
          ),
          child: Text(_getEmoji(data.icon), style: const TextStyle(fontSize: 120)),
        ),
        Text("${data.temperature.round()}°", style: const TextStyle(color: Colors.white, fontSize: 110, fontWeight: FontWeight.w100)),
        Text(data.description.toUpperCase(), style: const TextStyle(color: Colors.white60, fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: 4)),
      ],
    );
  }

  Widget _buildModernGlassCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withValues(alpha: 0.5), // Glass effect
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _statTile(Icons.water_drop_rounded, "${data.humidity}%", "HUMIDITY"),
          Container(height: 40, width: 1, color: Colors.white10),
          _statTile(Icons.air_rounded, "${data.windSpeed} m/s", "WIND"),
        ],
      ),
    );
  }

  Widget _statTile(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.cyanAccent, size: 28),
        const SizedBox(height: 10),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _circleIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white10),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  void _showCityPicker(BuildContext context) {
    final cities = ["Andijon", "Buxoro", "Farg'ona", "Jizzax", "Namangan", "Navoiy", "Qashqadaryo", "Qoraqalpog'iston", "Samarqand", "Sirdaryo", "Surxondaryo", "Toshkent", "Xorazm"];
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
      builder: (_) => ListView.separated(
        padding: const EdgeInsets.all(30),
        itemCount: cities.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (ctx, i) => ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          tileColor: Colors.white.withValues(alpha: 0.03),
          title: Text(cities[i], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 16),
          onTap: () {
            context.read<WeatherBloc>().add(GetWeatherByCity(cities[i]));
            Navigator.pop(ctx);
          },
        ),
      ),
    );
  }

  String _getEmoji(String icon) {
    if (icon.contains('01')) return icon.contains('d') ? '☀️' : '🌙';
    if (icon.contains('02')) return '⛅';
    if (icon.contains('03') || icon.contains('04')) return '☁️';
    if (icon.contains('09') || icon.contains('10')) return '🌧️';
    if (icon.contains('13')) return '❄️';
    return '🌤️';
  }
}