import 'pembiayaan.dart';
import 'kalkulator_kredit.dart';

class KreditUsaha extends Pembiayaan with KalkulatorKredit {
  String? _jenisusaha;

  get getjenisusaha {
    return _jenisusaha;
  }

  set setjenisusaha(inputusaha) {
    _jenisusaha = inputusaha;
  }

  KreditUsaha({
    super.nokontrak,
    super.namanasabah,
    super.pokokpinjaman,
    super.tenorbulan,
    String? jenisusaha,
  }) {
    _jenisusaha = jenisusaha;
  }

  @override
  void cetakkontrak() {
    var totalestimasi = hitungtotalbayar(pokokpinjaman ?? 0, tenorbulan ?? 0, 0);
    print("No Kontrak : $nokontrak || Nasabah : $namanasabah [Kredit Usaha] || Pokok : $pokokpinjaman || Usaha : $getjenisusaha || Tenor : $tenorbulan Bulan || Estimasi Total Bayar : $totalestimasi");
  }
}