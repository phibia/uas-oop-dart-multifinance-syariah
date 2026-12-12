class Pembiayaan {
  String? nokontrak;
  String? namanasabah;
  double? pokokpinjaman;
  int? tenorbulan;

  Pembiayaan({
    this.nokontrak,
    this.namanasabah,
    this.pokokpinjaman,
    this.tenorbulan,
  });

  void cetakkontrak() {
    print("No Kontrak : $nokontrak || Nasabah : $namanasabah || Pokok : $pokokpinjaman || Tenor : $tenorbulan Bulan");
  }
}