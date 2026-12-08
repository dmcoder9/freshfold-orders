
int divRound(int n, int d, {bool halfEven = false}){
  final q = n ~/d, r2 = n % d * 2;
  return r2 > d || (r2 == d && !(halfEven && q.isEven)) ? q + 1 : q;
}