extension BoolStuff on bool {
  String yOrN() {
    if (this == true) {
      return "Yes";
    }
    return "No";
  }
}
