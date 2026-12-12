mixin KalkulatorKredit {
  double hitungtotalbayar(double pokok, int tenor, int telathari) {
    double total = pokok + (pokok * 0.015 * tenor);

    if (pokok > 50000000) {
      total = total + (pokok * 0.02);
    }

    if (tenor <= 6) {
      if (total - 500000 >= pokok) {
        total = total - 500000;
      }
    }

    if (telathari > 0) {
      total = total + (telathari * 25000);
      if (telathari > 7) {
        total = total + 150000;
      }
    }

    return total;
  }
}