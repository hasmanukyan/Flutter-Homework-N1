int sumNested(dynamic obj) {
  switch (obj) {
    case int n:
      return n;
    case double d:
      return d.floor();
    case String s:
      return sumAscii(s);
    case List<dynamic> l:
      return l.fold(0, (prev, element) => prev + sumNested(element));
    case Map<dynamic, dynamic> m:
      return m.values.fold(0, (prev, element) => prev + sumNested(element));
    case (var first, var second):
      return sumPair(first, second);
    case (first: var f, second: var s):
      return sumPair(f, s);
    default:
      return 0;
  }
}

int sumPair(dynamic a, dynamic b) {
  return sumNested(a) + sumNested(b);
}

int sumAscii(String s) {
  int sum = 0;
  for (var codeUnit in s.codeUnits) {
    sum += codeUnit;
  }
  return sum;
}




