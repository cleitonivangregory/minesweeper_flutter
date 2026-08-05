class Cell {
  bool hasMine;
  bool isOpen;
  int neighboringMines;

  Cell({this.hasMine = false, this.isOpen = false, this.neighboringMines = 0});

  bool get isEmpty => neighboringMines == 0;

  void open() => isOpen = true;
}
