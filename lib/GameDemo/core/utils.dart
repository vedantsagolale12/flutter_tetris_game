List<List<int>> rotateMatrix(List<List<int>> matrix) {
  final rows = matrix.length;
  final cols = matrix[0].length;
  return List.generate(
    cols,
    (i) => List.generate(rows, (j) => matrix[rows - j - 1][i]),
  );
}
