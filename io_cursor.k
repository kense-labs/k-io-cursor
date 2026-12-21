namespace io_cursor;

import std;

struct Cursor { pos: i64 = 0 }
inline fn remaining(c: const Cursor&, len: i64) -> i64 {
    if c.pos < 0 || c.pos >= len { return 0; }
    return len - c.pos;
}
inline fn seek(c: Cursor&, pos: i64, len: i64) -> bool {
    if pos < 0 || pos > len { return false; }
    c.pos = pos;
    return true;
}
inline fn skip(c: Cursor&, n: i64, len: i64) -> bool {
    if n < 0 || c.pos < 0 || c.pos > len || n > len - c.pos { return false; }
    c.pos += n;
    return true;
}
inline fn read_u8(c: Cursor&, s: const u8[:]) -> u8, bool {
    if c.pos < 0 || c.pos >= s.len { return 0, false; }
    let v = s[c.pos];
    c.pos += 1;
    return v, true;
}
inline fn read_bytes(c: Cursor&, s: const u8[:], dst: u8[:]) -> bool {
    let n = dst.len;
    if c.pos < 0 || c.pos > s.len - n { return false; }
    let p = c.pos;
    let end = p + n;
    if p < 0 || p > end || end > s.len { return false; }
    let view = s[p..end];
    let m = if dst.len < view.len { dst.len } else { view.len };
    for i in m { dst[i] = view[i]; }
    c.pos = end;
    return true;
}
inline fn peek_at(c: const Cursor&, s: const u8[:], n: i64, little: bool) -> u64, bool {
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
    return v, true;
}
inline fn read_at(c: Cursor&, s: const u8[:], n: i64, little: bool) -> u64, bool {
    let v, ok = peek_at(c, s, n, little);
    if !ok { return 0, false; }
    c.pos += n;
    return v, true;
}
