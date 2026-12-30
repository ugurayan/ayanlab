/// Platform izin eşleşmesi; backend (AccountingPermissions.has) ve web (can) ile aynı kurallar.
/// Her grant `kaynak:işlem` biçimindedir; segment başına `*` joker olabilir.
bool canPermission(Iterable<String> grants, String permission) {
  final p = permission.split(':');
  for (final g in grants) {
    if (g == permission) return true;
    final x = g.split(':');
    if (x.length == 3 &&
        p.length == 3 &&
        x[0] == p[0] &&
        (x[1] == '*' || x[1] == p[1]) &&
        (x[2] == '*' || x[2] == p[2])) {
      return true;
    }
  }
  return false;
}
