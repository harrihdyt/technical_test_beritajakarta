void main() {
  for (int i = 1; i <= 100; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print('BeritaJakarta');
    } else if (i % 3 == 0) {
      print('berita');
    } else if (i % 5 == 0) {
      print('jakarta');
    } else {
      print(i);
    }
  }
}
