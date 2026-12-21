namespace io_cursor;

import std;

struct Cursor { pos: i64 = 0 }
inline fn read_at(c: Cursor&, s: const u8[:], n: i64, little: bool) -> u64, bool {
    if n < 1 || n > 8 || c.pos < 0 || c.pos > s.len - n { return 0, false; }
    let p = c.pos; let end = p + n;
    if p < 0 || p > end || end > s.len { return 0, false; }
    let view = s[p..end];
    var v: u64 = 0;
    if little {
        for i in view.len { v = (v << 8) | view[view.len - 1 - i]; }
    } else {
        for i in view.len { v = (v << 8) | view[i]; }
    }
    c.pos = end; return v, true;
}
