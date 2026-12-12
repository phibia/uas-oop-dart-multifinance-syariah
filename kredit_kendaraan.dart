import 'pembiayaan.dart';
import 'kalkulator_kredit.dart';

class KreditKendaraan extends Pembiayaan with KalkulatorKredit {
  double? _uangmuka;

  get getuangmuka {
    return _uangmuka;
  }

  set setuangmuka(inputdp) {
    _uangmuka = inputdp;
  }

  KreditKendaraan({
    super.nokontrak,
    super.namanasabah,
    super.pokokpinjaman,
    super.tenorbulan,
    double? uangmuka,
  }) {
    _uangmuka = uangmuka;
  }

  @override
  void cetakkontrak() {
    var totalestimasi = hitungtotalbayar(pokokpinjaman ?? 0, tenorbulan ?? 0, 0);
    print("No Kontrak : $nokontrak || Nasabah : $namanasabah [Kredit Kendaraan] || Pokok : $pokokpinjaman || DP : $getuangmuka || Tenor : $tenorbulan Bulan || Estimasi Total Bayar : $totalestimasi");
  }
}