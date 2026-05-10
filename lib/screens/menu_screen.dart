import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/game_provider.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import 'score_screen.dart';
import 'market_screen.dart';
import 'setup_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Sayfa açıldığında ismi controller'a yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<GameProvider>();
      _nameController.text = provider.userName;
    });
  }

  void _showNameEditDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF2A0845),
        title: const Text('Kullanıcı Adı Değiştir', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: _nameController,
          style: const TextStyle(color: Colors.white),
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            hintText: 'Yeni isim girin',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white.withOpacity(0.3))),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.purpleAccent)),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('İPTAL', style: TextStyle(color: Colors.white70))),
          ElevatedButton(
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                context.read<GameProvider>().updateUserName(_nameController.text);
                Navigator.pop(ctx);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent),
            child: const Text('KAYDET', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();

    return Scaffold(
      body: GradientBackground(
        child: Stack(
            children: [
              // PDF: Sol üstte kullanıcı adı (tıklanabilir)
              Positioned(
                top: 10,
                left: 16,
                child: GestureDetector(
                  onTap: _showNameEditDialog,
                  child: Row(
                    children: [
                      const Icon(Icons.person_pin, color: Colors.white, size: 30),
                      const SizedBox(width: 8),
                      Text(
                        provider.userName.isEmpty ? "İsim Girin" : provider.userName,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ),
              
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Animasyonlu Logo Görünümü için GlassCard
                      GlassCard(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
                        hasBorder: true,
                        child: Column(
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.purpleAccent.withOpacity(0.5), width: 2),
                                boxShadow: [
                                  BoxShadow(color: Colors.purpleAccent.withOpacity(0.3), blurRadius: 20, spreadRadius: 5)
                                ]
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'WORD\nCRUSH',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 6, height: 1.1),
                            ),
                            const SizedBox(height: 12),
                            Text('Kelime Patlatma Oyunu', style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.8), letterSpacing: 1.5)),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 50),

                      _buildButton(
                        'YENİ OYUN',
                        Icons.play_arrow,
                        Colors.green,
                        () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const GameSetupScreen()));
                        },
                      ),

                      _buildButton('SKOR TABLOSU', Icons.leaderboard, Colors.blue, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const ScoreScreen()));
                      }),
                      _buildButton('MARKET', Icons.shopping_cart, Colors.orange, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketScreen()));
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }

  Widget _buildButton(String text, IconData icon, Color color, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
