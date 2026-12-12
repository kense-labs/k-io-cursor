namespace io_cursor;

import std;

struct Cursor { pos: i64 = 0 }
fn read_at(c: Cursor&, s: const u8[:], n: i64, little: bool) -> u64, bool {
    if n < 1 || n > 8 || c.pos < 0 || c.pos > s.len - n { return 0, false; }
    var v: u64 = 0; for i in n { let index = if little { n - 1 - i } else { i }; v = (v << 8) | s[c.pos + index]; }
    c.pos += n; return v, true;
}
