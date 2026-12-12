import 'dart:io';

import 'pembiayaan.dart';
import 'kredit_kendaraan.dart';
import 'kredit_usaha.dart';

void main(){
  List<Pembiayaan> daftarcabangA = [];
  List<Pembiayaan> daftarcabangB = [];
  List<Pembiayaan> daftarcabangC = [];
  List<Pembiayaan> daftarcabangD = [];
  var pin = 888;
  var sistemjalan = false;

  void menukeluar_selesai(){
    exit(0);
  }

  void menuutama(){
    print("=========================================");
    print("   PT NUSANTARA MULTIFINANCE SYARIAH     ");
    print("=========================================");
    print("1. Input Kontrak Pembiayaan");
    print("2. Lihat Daftar Kontrak & Audit Plafon");
    print("3. Kalkulator Simulasi Angsuran & Denda");
    print("4. Hapus / Pelunasan Kontrak");
    print("5. Keluar");
    print("=========================================");
    stdout.write("Pilih Opsi Menu Di Atas (1/2/3/4/5) = ");
    int pilihopsi = int.parse(stdin.readLineSync()!);

    switch(pilihopsi){
      case 1 :
        print("=========================================");
        print("       MENU INPUT KONTRAK PEMBIAYAAN     ");
        print("=========================================");
        print("1. Input Kontrak di Cabang A");
        print("2. Input Kontrak di Cabang B");
        print("3. Input Kontrak di Cabang C");
        print("4. Input Kontrak di Cabang D");
        print("=========================================");
        stdout.write("Pilih Cabang (A/B/C/D) = ");
        var pilihcabang = stdin.readLineSync()?.toUpperCase();

        if(pilihcabang == 'A' || pilihcabang == 'B' || pilihcabang == 'C' || pilihcabang == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Cabang!!");
        }

        switch(pilihcabang){
          case 'A' :
            print("Masukkan Nomor Kontrak = ");
            var masukkontrak = stdin.readLineSync();

            print("Masukkan Nama Nasabah = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Pokok Pinjaman = ");
            var masukpokok = double.parse(stdin.readLineSync()!);

            print("Masukkan Tenor (Bulan) = ");
            var masuktenor = int.parse(stdin.readLineSync()!);

            print("Jenis Pembiayaan (1. Kredit Kendaraan / 2. Kredit Usaha) = ");
            var jeniskredit = int.parse(stdin.readLineSync()!);

            if(jeniskredit == 1){
              print("Masukkan Uang Muka (DP) = ");
              var inputDp = double.parse(stdin.readLineSync()!);
              daftarcabangA.add(KreditKendaraan(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, uangmuka: inputDp));
            }else{
              print("Masukkan Jenis Usaha = ");
              var inputUsaha = stdin.readLineSync();
              daftarcabangA.add(KreditUsaha(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, jenisusaha: inputUsaha));
            }

            print("Anda Sudah Memasukkan Kontrak di Cabang A");
            break;

          case 'B' :
            print("Masukkan Nomor Kontrak = ");
            var masukkontrak = stdin.readLineSync();

            print("Masukkan Nama Nasabah = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Pokok Pinjaman = ");
            var masukpokok = double.parse(stdin.readLineSync()!);

            print("Masukkan Tenor (Bulan) = ");
            var masuktenor = int.parse(stdin.readLineSync()!);

            print("Jenis Pembiayaan (1. Kredit Kendaraan / 2. Kredit Usaha) = ");
            var jeniskredit = int.parse(stdin.readLineSync()!);

            if(jeniskredit == 1){
              print("Masukkan Uang Muka (DP) = ");
              var inputDp = double.parse(stdin.readLineSync()!);
              daftarcabangB.add(KreditKendaraan(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, uangmuka: inputDp));
            }else{
              print("Masukkan Jenis Usaha = ");
              var inputUsaha = stdin.readLineSync();
              daftarcabangB.add(KreditUsaha(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, jenisusaha: inputUsaha));
            }

            print("Anda Sudah Memasukkan Kontrak di Cabang B");
            break;

          case 'C' :
            print("Masukkan Nomor Kontrak = ");
            var masukkontrak = stdin.readLineSync();

            print("Masukkan Nama Nasabah = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Pokok Pinjaman = ");
            var masukpokok = double.parse(stdin.readLineSync()!);

            print("Masukkan Tenor (Bulan) = ");
            var masuktenor = int.parse(stdin.readLineSync()!);

            print("Jenis Pembiayaan (1. Kredit Kendaraan / 2. Kredit Usaha) = ");
            var jeniskredit = int.parse(stdin.readLineSync()!);

            if(jeniskredit == 1){
              print("Masukkan Uang Muka (DP) = ");
              var inputDp = double.parse(stdin.readLineSync()!);
              daftarcabangC.add(KreditKendaraan(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, uangmuka: inputDp));
            }else{
              print("Masukkan Jenis Usaha = ");
              var inputUsaha = stdin.readLineSync();
              daftarcabangC.add(KreditUsaha(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, jenisusaha: inputUsaha));
            }

            print("Anda Sudah Memasukkan Kontrak di Cabang C");
            break;

          case 'D' :
            print("Masukkan Nomor Kontrak = ");
            var masukkontrak = stdin.readLineSync();

            print("Masukkan Nama Nasabah = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Pokok Pinjaman = ");
            var masukpokok = double.parse(stdin.readLineSync()!);

            print("Masukkan Tenor (Bulan) = ");
            var masuktenor = int.parse(stdin.readLineSync()!);

            print("Jenis Pembiayaan (1. Kredit Kendaraan / 2. Kredit Usaha) = ");
            var jeniskredit = int.parse(stdin.readLineSync()!);

            if(jeniskredit == 1){
              print("Masukkan Uang Muka (DP) = ");
              var inputDp = double.parse(stdin.readLineSync()!);
              daftarcabangD.add(KreditKendaraan(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, uangmuka: inputDp));
            }else{
              print("Masukkan Jenis Usaha = ");
              var inputUsaha = stdin.readLineSync();
              daftarcabangD.add(KreditUsaha(nokontrak: masukkontrak, namanasabah: masuknama,
              pokokpinjaman: masukpokok, tenorbulan: masuktenor, jenisusaha: inputUsaha));
            }

            print("Anda Sudah Memasukkan Kontrak di Cabang D");
            break;
        }
        break;

      case 2:
        print("=========================================");
        print("      AUDIT KONTRAK & PLAFON CABANG      ");
        print("=========================================");
        print("1. Cabang A");
        print("2. Cabang B");
        print("3. Cabang C");
        print("4. Cabang D");
        print("Cek Cabang yang Ingin Diaudit");
        print("=========================================");
        stdout.write("Pilih Cabang (A/B/C/D) = ");
        var cabangaudit = stdin.readLineSync()!.toUpperCase();

        if(cabangaudit == 'A' || cabangaudit == 'B' || cabangaudit == 'C' || cabangaudit == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Cabang!!");
        }

        switch(cabangaudit){
          case 'A':
            print("=========================================");
            print("         DAFTAR KONTRAK CABANG-A         ");
            print("=========================================");

            if(daftarcabangA.isEmpty){
              print("Kontrak Pembiayaan di Cabang A Belum Tersimpan!!!");
            }else{
              var totalplafon = 0.0;
              for(int i = 0; i < daftarcabangA.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangA[i].cetakkontrak();
                totalplafon = totalplafon + (daftarcabangA[i].pokokpinjaman ?? 0);
              }
              print("Total Plafon Pembiayaan Cabang A = $totalplafon");
            }
            print("=========================================");
            break;

          case 'B':
            print("=========================================");
            print("         DAFTAR KONTRAK CABANG-B         ");
            print("=========================================");

            if(daftarcabangB.isEmpty){
              print("Kontrak Pembiayaan di Cabang B Belum Tersimpan!!!");
            }else{
              var totalplafon = 0.0;
              for(int i = 0; i < daftarcabangB.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangB[i].cetakkontrak();
                totalplafon = totalplafon + (daftarcabangB[i].pokokpinjaman ?? 0);
              }
              print("Total Plafon Pembiayaan Cabang B = $totalplafon");
            }
            print("=========================================");
            break;

          case 'C':
            print("=========================================");
            print("         DAFTAR KONTRAK CABANG-C         ");
            print("=========================================");

            if(daftarcabangC.isEmpty){
              print("Kontrak Pembiayaan di Cabang C Belum Tersimpan!!!");
            }else{
              var totalplafon = 0.0;
              for(int i = 0; i < daftarcabangC.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangC[i].cetakkontrak();
                totalplafon = totalplafon + (daftarcabangC[i].pokokpinjaman ?? 0);
              }
              print("Total Plafon Pembiayaan Cabang C = $totalplafon");
            }
            print("=========================================");
            break;

          case 'D':
            print("=========================================");
            print("         DAFTAR KONTRAK CABANG-D         ");
            print("=========================================");

            if(daftarcabangD.isEmpty){
              print("Kontrak Pembiayaan di Cabang D Belum Tersimpan!!!");
            }else{
              var totalplafon = 0.0;
              for(int i = 0; i < daftarcabangD.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangD[i].cetakkontrak();
                totalplafon = totalplafon + (daftarcabangD[i].pokokpinjaman ?? 0);
              }
              print("Total Plafon Pembiayaan Cabang D = $totalplafon");
            }
            print("=========================================");
            break;
        }
        break;

      case 3:
        print("=========================================");
        print("    KALKULATOR SIMULASI KREDIT & DENDA   ");
        print("=========================================");
        print("1. Simulasi Kredit Kendaraan");
        print("2. Simulasi Kredit Usaha");
        print("=========================================");
        stdout.write("Pilih Jenis Pembiayaan (1/2) = ");
        var pilihkredit = int.parse(stdin.readLineSync()!);

        print("Masukkan Pokok Pinjaman = ");
        var masukpokok = double.parse(stdin.readLineSync()!);

        print("Masukkan Tenor (Bulan) = ");
        var masuktenor = int.parse(stdin.readLineSync()!);

        print("Masukkan Jumlah Hari Keterlambatan (0 jika tepat waktu) = ");
        var masuktelat = int.parse(stdin.readLineSync()!);

        if(pilihkredit == 1){
          var kendaraan = KreditKendaraan();
          var totalbayar = kendaraan.hitungtotalbayar(masukpokok, masuktenor, masuktelat);
          print("Total Kewajiban Kredit Kendaraan = $totalbayar");
        }else{
          var usaha = KreditUsaha();
          var totalbayar = usaha.hitungtotalbayar(masukpokok, masuktenor, masuktelat);
          print("Total Kewajiban Kredit Usaha = $totalbayar");
        }
        print("=========================================");
        break;

      case 4:
        print("=========================================");
        print("       MENU PELUNASAN / HAPUS KONTRAK    ");
        print("=========================================");
        print("1. Cabang A");
        print("2. Cabang B");
        print("3. Cabang C");
        print("4. Cabang D");
        print("=========================================");
        stdout.write("Pilih Cabang (A/B/C/D) = ");
        var cabanghapus = stdin.readLineSync()!.toUpperCase();

        if(cabanghapus == 'A' || cabanghapus == 'B' || cabanghapus == 'C' || cabanghapus == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Cabang!!");
        }

        switch(cabanghapus){
          case 'A':
            if(daftarcabangA.isEmpty){
              print("Kontrak di Cabang A Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarcabangA.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangA[i].cetakkontrak();
              }
              stdout.write("Masukkan Nomor Kontrak yang Dilunasi/Dihapus = ");
              var kontrakhapus = stdin.readLineSync();

              bool ada = daftarcabangA.any((element) => element.nokontrak == kontrakhapus);
              if(ada){
                daftarcabangA.removeWhere((element) => element.nokontrak == kontrakhapus);
                print("Kontrak Berhasil Dihapus dari Cabang A!");
              }else{
                print("Nomor Kontrak Tidak Ditemukan!");
              }
            }
            break;

          case 'B':
            if(daftarcabangB.isEmpty){
              print("Kontrak di Cabang B Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarcabangB.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangB[i].cetakkontrak();
              }
              stdout.write("Masukkan Nomor Kontrak yang Dilunasi/Dihapus = ");
              var kontrakhapus = stdin.readLineSync();

              bool ada = daftarcabangB.any((element) => element.nokontrak == kontrakhapus);
              if(ada){
                daftarcabangB.removeWhere((element) => element.nokontrak == kontrakhapus);
                print("Kontrak Berhasil Dihapus dari Cabang B!");
              }else{
                print("Nomor Kontrak Tidak Ditemukan!");
              }
            }
            break;

          case 'C':
            if(daftarcabangC.isEmpty){
              print("Kontrak di Cabang C Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarcabangC.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangC[i].cetakkontrak();
              }
              stdout.write("Masukkan Nomor Kontrak yang Dilunasi/Dihapus = ");
              var kontrakhapus = stdin.readLineSync();

              bool ada = daftarcabangC.any((element) => element.nokontrak == kontrakhapus);
              if(ada){
                daftarcabangC.removeWhere((element) => element.nokontrak == kontrakhapus);
                print("Kontrak Berhasil Dihapus dari Cabang C!");
              }else{
                print("Nomor Kontrak Tidak Ditemukan!");
              }
            }
            break;

          case 'D':
            if(daftarcabangD.isEmpty){
              print("Kontrak di Cabang D Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarcabangD.length; i++){
                stdout.write("${i + 1}. ");
                daftarcabangD[i].cetakkontrak();
              }
              stdout.write("Masukkan Nomor Kontrak yang Dilunasi/Dihapus = ");
              var kontrakhapus = stdin.readLineSync();

              bool ada = daftarcabangD.any((element) => element.nokontrak == kontrakhapus);
              if(ada){
                daftarcabangD.removeWhere((element) => element.nokontrak == kontrakhapus);
                print("Kontrak Berhasil Dihapus dari Cabang D!");
              }else{
                print("Nomor Kontrak Tidak Ditemukan!");
              }
            }
            break;
        }
        break;

      case 5:
        menukeluar_selesai();
        break;
    }
  }

  void menumasukpin(){
    print("=============================");
    print("        MASUK PIN ANDA       ");
    print("=============================");
    stdout.write("Masukkan PIN Anda (Angka) = ");
    var masukpinn = int.parse(stdin.readLineSync()!);

    if(masukpinn == pin){
      print("Selamat Anda Berhasil Memasukkan PIN yang Benar!!!");
      sistemjalan = true;
    }else{
      print("PIN Salah! Mohon untuk Mencoba Lagi");
    }
  }

  while(sistemjalan == false){
    menumasukpin();
  }

  while(sistemjalan == true){
    menuutama();
  }
}