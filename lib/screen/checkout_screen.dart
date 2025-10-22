import 'package:flutter/material.dart';
import 'dart:math' show Random, sin, cos, atan2, sqrt, pi;
import 'package:intl/intl.dart';
import 'transaksi_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final int total;
  final void Function(Map<String, dynamic> trx) onSelesai;

  const CheckoutScreen({
    super.key,
    required this.total,
    required this.onSelesai,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  String nama = "";
  String? selectedKecamatan;
  String? selectedDesa;
  String detailJalan = "";
  int ongkir = 0;
  double jarakKm = 0;
  bool loading = false;

  final double penjualLat = -6.8957;
  final double penjualLng = 112.6440;

  // Data lengkap kecamatan + desa Gresik
  final Map<String, Map<String, dynamic>> kecamatanData = {
    "Wringinanom": {
      "desa": [
        "Kedunganyar","Kepuhklagen","Kesambenkulon","Lebanisuko","Lebaniwaras",
        "Mondoluku","Pasinan","Lemahputih","Pedagangan","Sembung","Sooko",
        "Sumberame","Sumbergede","Sumberwaru","Sumengko","Watestanjung",
        "Wringinanom"
      ], "kodePos":"61176"
    },
    "Driyorejo": {
      "desa": [
        "Bambe","Banjaran","Cangkir","Driyorejo","Gadung","Karangandong",
        "Kesambenwetan","Krikilan","Mojosarirejo","Mulung","Petiken",
        "Randegansari","Sumput","Tanjungan","Tenaru","Wedaraanom"
      ], "kodePos":"61177"
    },
    "Kedamean": {
      "desa": [
        "Banyuurip","Belahan","Rejo","Cermenlerek","Glindah","Katimoho",
        "Kedamean","Lampah","Menunggal","Mojowuku","Ngepung","Sidoraharjo",
        "Slempit","Tanjung","Tulung","Turirejo"
      ], "kodePos":"61175"
    },
    "Menganti": {
      "desa": [
        "Beton","Boboh","Boteng","Bringkang","Domas","Drancang","Gadingwatu",
        "Gempolkurung","Hendrosari","Hulaan","Kepatihan","Laban","Menganti",
        "Mojotengah","Pelemwatu","Pengalangan","Pranti","PutatLor","Randupadangan",
        "Setro","Sidojangkung","Sidowungu"
      ], "kodePos":"61174"
    },
    "Cerme": {
      "desa": [
        "Banjarsari","Betiting","CagakAgung","CermeKidul","Cerme Lor","Dadapkuning",
        "Dampaan","Dooro","Dungus","Gedangkulut","Guranganyar","Iker-iker",
        "GegerJono","Kambingan","Kandangan","Lengkong","Morowudi","Ngabetan",
        "Ngembung","Padeg","Pandu","Semampir","Sukoanyar","Tambakberas","Wedani"
      ], "kodePos":"61171"
    },
    "Benjeng": {
      "desa": [
        "Balongmojo","Balongtunjung","Banter","Bengkelolor","Bulangkulon","Bulurejo",
        "Deliksumber","Dermo","Gluranploso","Jatirembe","Jogodalu","Kalipadang",
        "Karangankidul","Kedungrukem","Kedungsekar","Klampok","Lundo","Metatu",
        "Munggugebang","Munggugianti","Punduttrate","Sedapurklagen","Sirnoboyo"
      ], "kodePos":"61172"
    },
    "Balongpanggang": {
      "desa": [
        "Babatan","Balongpanggang","Bandungsekaran","Banjaragung","Brangkal",
        "Dapet","Dohoagung","Ganggang","Jombangdelik","Karangsemanding","Kedungpring",
        "Kedungsumber","Klotok","Mojogede","Ngampel","Ngasin","Pacuh","Pinggir",
        "Pucung","Sekarputih","Tanahlandean","Tenggor","Wahas","Wonorejo","Wotansari"
      ], "kodePos":"61173"
    },
    "Duduksampeyan": {
      "desa": [
        "Ambeng-ambeng","Watangrejo","Bendungan","DudukSampeyan","Glanggang",
        "Gredek","Kandangan","Kawistowindu","Kemudi","KramatKulon","Palebon",
        "Pandanan","Panjunan","Petisbenem","Samirplapan","Setrohadi","Sumari",
        "Sumengko","Tambakrejo","Tebaloan","Tirem","Tumapel","WadakKidul","WadakLor"
      ], "kodePos":"61162"
    },
    "Kebomas": {
      "desa": [
        "Dahanrejo","Giri","Karangkering","Kedanyang","Kembangan","Klangonan",
        "Randuagung","Segoromadu","Sekarkurung","Sukorejo","Gending","Gulomantung",
        "Indro","KawisAnyar","Kebomas","Ngargosari","Prambangan","Sidomoro",
        "Sidomukti","Singosari","Tenggulunan"
      ], "kodePos":"61121-61125"
    },
    "Gresik": {
      "desa": [
        "Gapurosukolilo","Kramatinggil","Pulopancikan","Sidorukun","Bedilan",
        "Karangpoh","Karangturi","Kebungson","Kemuteran","Kroman","Lumpur",
        "Ngipik","Pekauman","Pekelingan","Sidokumpu","Sukodono","Sukorame",
        "Tlogopatut","TlogopojokTrate"
      ], "kodePos":"61111-61119"
    },
    "Manyar": {
      "desa": [
        "Banjarsari","Banyuwangi","Betoyoguci","Betoyokauman","Gumeno","Karangrejo",
        "Leran","Manyar","Sidomukti Manyar","Sidorukun","Manyarejo","Morobakung",
        "Ngampel","Peganden","Pejangganan","Pongangan","Roomo","Sembayat",
        "Suci","Sukomulyo","Sumberejo","Tanggulrejo","Tebalo","Yosowilangun"
      ], "kodePos":"61151"
    },
    "Bungah": {
      "desa": [
        "Abar‐Abir","Bedanten","Bungah","Gumeng","Indrodelik","Kemangi","Kisik",
        "Kramat","Masangan","Melirang","Mojopurogede","Mojopurowetan","Pegundan",
        "Raciwetan","Sidokumpul","Sidomukti","Sidorejo","Sukorejo","Sukowati",
        "Sungonlegowo","Tanjungwidoro","Watuagung"
      ], "kodePos":"61152"
    },
    "Sidayu": {
      "desa": [
        "Asempapak","Bunderan","Gedangan","Golokan","Kauman","Kertosono",
        "Lasem","Mriyunan","Ngawen","Pengulu","Purwodadi","RaciKulon",
        "RaciTengah","Randuboto","SambiPondok","Sedagaran","Sidomulyo",
        "Srowo","Sukorejo","Wadeng","MojoAsem"
      ], "kodePos":"61153"
    },
    "Dukun": {
      "desa": [
        "Babakbawo","Babaksari","Bangeran","Baron","Bulangan","Dukuhkembar",
        "Dukunanyar","Gedongkedoan","Imaan","Jrebeng","Kalirejo","Karangcangkring",
        "Lowayu","Madumulyorejo","Mentaras","Mojopetung","Padangbandung",
        "Petiyintunggal","Sambogunung","Sawo","Sekargadung","SembunganKidul",
        "Sembunganyar","Tebuwung","Tiremenggal","Wonokerto"
      ], "kodePos":"61155"
    },
    "Panceng": {
      "desa": [
        "Doudo","Wotan","Petung","Sukodono","Serah","Sumurber","Ketanen",
        "Pantenan","Siwalan","Prupuh","Dalegan","Campurejo","Banyutengah",
        "Surowiti"
      ], "kodePos":"61156"
    },
    "Ujungpangkah": {
      "desa": [
        "Banyuurip","Bolo","Cangaan","Glatik","Gosari","Karangrejo",
        "Kebonagung","Ketapanglor","Ngemboh","Pangkahkulon","Pangkahwetan",
        "Sekapuk","Tanjangawan"
      ], "kodePos":"61154"
    },
    "Sangkapura": {
      "desa": [
        "Balikterus","Bululanjang","Daun","Deketagung","Gunungteguh",
        "Kebuntelukdalam","Kotakusuma","Kumalasa","Lebak","Patarselamat",
        "PudakitBarat","PudakitTimur","Sawahmulya","Sidogedungbatu",
        "Sungairujing","Sungaiteluk","Suwari"
      ], "kodePos":"61181"
    },
    "Tambak": {
      "desa": [
        "Diponggo","Gelam","Grejeg","Kelompanggubug","Kepuhlegundi","Kepuhteluk",
        "Pekalongan","Peromaan","Sukalela","Sukaoneng","Tambak","Tanjungori",
        "Telukjatidawang"
      ], "kodePos":"61182"
    },
  };

  final NumberFormat formatter = NumberFormat("#,###", "id_ID");

  double hitungJarakKm(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371.0;
    double dLat = _deg2rad(lat2 - lat1);
    double dLon = _deg2rad(lon2 - lon1);
    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_deg2rad(lat1)) *
            cos(_deg2rad(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * pi / 180;

  int hitungOngkir(double jarakKm) {
    if (jarakKm <= 0.5) return 0;
    return (jarakKm.ceil()) * 2000;
  }

  void updateOngkirRealtime() {
    if (selectedKecamatan != null) {
      double pembeliLat = penjualLat + Random().nextDouble() * 0.05;
      double pembeliLng = penjualLng + Random().nextDouble() * 0.05;
      double jarak = hitungJarakKm(penjualLat, penjualLng, pembeliLat, pembeliLng);
      setState(() {
        jarakKm = jarak;
        ongkir = hitungOngkir(jarak);
      });
    }
  }

  Future<void> prosesCheckout() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedKecamatan == null || selectedDesa == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pilih kecamatan dan desa")),
      );
      return;
    }

    _formKey.currentState!.save();
    setState(() => loading = true);

    try {
      await Future.delayed(const Duration(milliseconds: 700));

      double pembeliLat = penjualLat + Random().nextDouble() * 0.05;
      double pembeliLng = penjualLng + Random().nextDouble() * 0.05;
      jarakKm = hitungJarakKm(penjualLat, penjualLng, pembeliLat, pembeliLng);
      ongkir = hitungOngkir(jarakKm);
      int totalBayar = widget.total + ongkir;

      final trx = {
        "id": DateTime.now().millisecondsSinceEpoch.toString(),
        "nama": nama.trim(),
        "kecamatan": selectedKecamatan,
        "desa": selectedDesa,
        "detailJalan": detailJalan.trim(),
        "jarak": jarakKm,
        "ongkir": ongkir,
        "totalBelanja": widget.total,
        "totalBayar": totalBayar,
        "metodePembayaran": "E-Wallet",
        "waktu": DateTime.now().toIso8601String(),
      };

      if (!mounted) return;
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text("Pembayaran Berhasil"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Transaksi kamu sudah diproses."),
              const SizedBox(height: 12),
              Text(
                "Total Bayar: Rp ${NumberFormat("#,###", "id_ID").format(totalBayar)}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );

      widget.onSelesai(trx);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => TransaksiScreen(trx: trx)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal checkout: $e")),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final int totalBayar = widget.total + ongkir;

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 📍 Alamat Penerima
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Alamat Penerima",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      TextFormField(
                        decoration:
                            const InputDecoration(labelText: "Nama Penerima"),
                        onSaved: (val) => nama = val ?? "",
                        validator: (val) =>
                            val == null || val.trim().isEmpty
                                ? "Wajib diisi"
                                : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        decoration:
                            const InputDecoration(labelText: "Detail Jalan"),
                        onSaved: (val) => detailJalan = val ?? "",
                        validator: (val) =>
                            val == null || val.trim().isEmpty
                                ? "Wajib diisi"
                                : null,
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        decoration:
                            const InputDecoration(labelText: "Pilih Kecamatan"),
                        value: selectedKecamatan,
                        items: kecamatanData.keys
                            .map((k) => DropdownMenuItem<String>(
                                  value: k,
                                  child: Text(k),
                                ))
                            .toList(),
                        onChanged: (val) {
                          setState(() {
                            selectedKecamatan = val;
                            selectedDesa = null;
                          });
                          updateOngkirRealtime();
                        },
                        validator: (val) =>
                            val == null ? "Kecamatan wajib dipilih" : null,
                      ),
                      const SizedBox(height: 12),
                      if (selectedKecamatan != null)
                        DropdownButtonFormField<String>(
                          decoration:
                              const InputDecoration(labelText: "Pilih Desa"),
                          value: selectedDesa,
                          items: (kecamatanData[selectedKecamatan]!["desa"]
                                  as List<String>)
                              .map((d) => DropdownMenuItem<String>(
                                    value: d,
                                    child: Text(d),
                                  ))
                              .toList(),
                          onChanged: (val) => setState(() => selectedDesa = val),
                          validator: (val) =>
                              val == null ? "Desa wajib dipilih" : null,
                        ),
                    ]),
              ),
            ),
            const SizedBox(height: 16),

            // 💳 Metode Pembayaran
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child:
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Row(
                    children: [
                      Icon(Icons.account_balance_wallet, color: Colors.red),
                      SizedBox(width: 10),
                      Text("Pembayaran via E-Wallet",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: Image.asset("assets/qr_ewallet.png",
                        height: 200, fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 8),
                  const Center(
                    child: Text(
                      "Tunjukkan kode QR ini ke Merchant/Kasir\nuntuk melakukan pembayaran",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  )
                ]),
              ),
            ),
            const SizedBox(height: 16),

            // 📦 Ringkasan Belanja
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total Belanja"),
                        Text("Rp ${formatter.format(widget.total)}"),
                      ]),
                  const SizedBox(height: 8),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Ongkir (otomatis)"),
                        Text("Rp ${formatter.format(ongkir)}"),
                      ]),
                  const Divider(),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total Bayar",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        Text("Rp ${formatter.format(totalBayar)}",
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green)),
                      ]),
                ]),
              ),
            ),
            const SizedBox(height: 20),

            // 🟢 Tombol Checkout
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: loading ? null : prosesCheckout,
              child: loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.0))
                  : Text("Bayar Rp ${formatter.format(totalBayar)}",
                      style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 16),

            // 🏡 Ringkasan Alamat + Ongkir Real-time
            if (selectedKecamatan != null && selectedDesa != null)
              Card(
                color: Colors.grey[100],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Ringkasan Pengiriman",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      Text("📍 $detailJalan, $selectedDesa, $selectedKecamatan"),
                      Text("🚚 Estimasi Ongkir: Rp ${formatter.format(ongkir)}"),
                      Text(
                        "🧭 Jarak: ${jarakKm.toStringAsFixed(2)} km",
                        style:
                            const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
