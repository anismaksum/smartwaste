import 'package:flutter/material.dart';
import 'profile_screen.dart';

// 1. MODEL DATA (Harus di paling atas atau luar class)
class Transaction {
  final String type;
  final String weight;
  final String points;
  final String date;
  Transaction(this.type, this.weight, this.points, this.date);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Wadah data riwayat utama
  List<Transaction> historyData = [];

  @override
  Widget build(BuildContext context) {
    // List halaman dengan pengiriman data yang benar
    final List<Widget> pages = [
      HomeContent(
        onNewTransaction: (tx) {
          setState(() {
            historyData.insert(0, tx); // Tambah ke riwayat paling atas
          });
        },
      ),
      HistoryScreen(transactions: historyData),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF0D1B1E),
        selectedItemColor: const Color(0xFF2ECC71),
        unselectedItemColor: Colors.white30,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_delete_rounded),
            label: 'Setor',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN 1: SETOR (DENGAN TOMBOL KURIR) ---
class HomeContent extends StatefulWidget {
  final Function(Transaction) onNewTransaction;
  const HomeContent({super.key, required this.onNewTransaction});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  int totalEcoPts = 2450;

  // Fungsi Pop-up Input Berat
  void _showSetorSheet(String type, int rate) {
    final controller = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A2C2E),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Setor $type",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Berat (Kg)",
                labelStyle: TextStyle(color: Colors.white54),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.white12),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2ECC71),
                ),
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    int weight = int.parse(controller.text);
                    int pts = weight * rate;

                    setState(() => totalEcoPts += pts);

                    // KIRIM DATA KE LIST RIWAYAT
                    widget.onNewTransaction(
                      Transaction(type, "$weight Kg", "+$pts Pts", "Baru saja"),
                    );

                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Berhasil setor $type!")),
                    );
                  }
                },
                child: const Text(
                  "KONFIRMASI",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Fungsi Pop-up Kurir
  void _showKurirDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A2C2E),
        title: const Text(
          "Panggil Kurir",
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          "Kurir SmartWaste akan menuju lokasi Anda dalam 15-30 menit.",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("BATAL"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2ECC71),
            ),
            child: const Text("OKE", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0D1B1E),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "SmartWaste Reward",
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              Text(
                "$totalEcoPts Eco Pts",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2ECC71),
                ),
              ),
              const SizedBox(height: 30),

              // Grid Sampah
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.85,
                children: [
                  _card("PLASTIK", Icons.layers_outlined, 50),
                  _card("LOGAM", Icons.settings_suggest_outlined, 120),
                  _card("KERTAS", Icons.description_outlined, 30),
                  _card("KACA", Icons.auto_awesome_motion_outlined, 80),
                ],
              ),

              const SizedBox(height: 35),

              // TOMBOL KURIR YANG TADI ILANG
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _showKurirDialog,
                  icon: const Icon(Icons.local_shipping_rounded),
                  label: const Text(
                    "PANGGIL KURIR PENJEMPUT",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2ECC71),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "MUHAMMAD ANIS MAKSUM WINARSO",
                  style: TextStyle(color: Colors.white10, fontSize: 10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(String title, IconData icon, int rate) {
    return InkWell(
      onTap: () => _showSetorSheet(title, rate),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A2C2E),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFF2ECC71)),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "$rate Pts/Kg",
              style: const TextStyle(color: Colors.white30, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

// --- HALAMAN 2: RIWAYAT ---
class HistoryScreen extends StatelessWidget {
  final List<Transaction> transactions;
  const HistoryScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0D1B1E),
      child: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(25),
              child: Text(
                "RIWAYAT SETORAN",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            Expanded(
              child: transactions.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada transaksi.",
                        style: TextStyle(color: Colors.white24),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        final item = transactions[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A2C2E),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.type,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    item.weight,
                                    style: const TextStyle(
                                      color: Colors.white54,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    item.points,
                                    style: const TextStyle(
                                      color: Color(0xFF2ECC71),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    item.date,
                                    style: const TextStyle(
                                      color: Colors.white24,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ],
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
