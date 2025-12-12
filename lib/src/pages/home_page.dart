import 'package:flutter/material.dart';
import '../services/nasa_api.dart';
import '../models/apod_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/space_background.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final api = NasaApiService();
  Apod? currentApod;
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    fetchApod();
  }

  Future<void> fetchApod() async {
    setState(() {
      loading = true;
      error = '';
    });

    try {
      final apod = await api.fetchRandomApod();
      setState(() {
        currentApod = apod;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.velocity.pixelsPerSecond.dx > 200) {
            fetchApod(); // swipe right to get new random image
          }
        },
        child: SpaceBackground(
          child: SafeArea(
            child: loading
                ? const Center(
              child: CircularProgressIndicator(color: Colors.white),
            )
                : currentApod == null
                ? Center(
              child: Text(
                error,
                style: const TextStyle(color: Colors.white),
              ),
            )
                : Column(
              children: [
                const SizedBox(height: 20),
                GlassCard(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      currentApod!.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                /// IMAGE with Glass UI
                if (currentApod!.mediaType == "image")
                  GlassCard(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        currentApod!.url,
                        height: 300,
                        fit: BoxFit.cover,
                        loadingBuilder:
                            (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ));
                        },
                        errorBuilder: (context, error, stackTrace) =>
                        const Center(
                            child: Icon(Icons.broken_image,
                                color: Colors.white, size: 50)),
                      ),
                    ),
                  )
                else
                  const Text(
                    "Video APOD — cannot display preview",
                    style: TextStyle(color: Colors.white70),
                  ),

                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    child: GlassCard(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          currentApod!.explanation,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                const Text(
                  "Swipe right to see another space image ✨",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
