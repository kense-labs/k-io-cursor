import std;
import io_cursor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 90 {
        let off = i / 10;
        let n = i % 10;
        var c = io_cursor::Cursor { pos: off };
        let bytes: u8[8] = [1; 8];
        let pv, pok = io_cursor::peek_at(c, bytes[..], n, false);
        let v, ok = io_cursor::read_at(c, bytes[..], n, false);
        let want = n > 0 && n + off <= 8;
        law(i, want, ok, pok == want && pv == v && c.pos == off + (if want { n } else { 0 }) && (v > 0) == want && io_cursor::remaining(c, 8) == 8 - c.pos);
    }
    for off in 0..5 {
        var c = io_cursor::Cursor { .. };
        let sok = io_cursor::seek(c, off, 6);
        let ch, cok = io_cursor::read_u8(c, "ABCDEF");
        var buf: u8[2] = [0; 2];
        let bok = io_cursor::read_bytes(c, "ABCDEF", buf[..]);
        let want_b = off + 3 <= 6;
        law(90 + off, want_b, bok, sok && cok && ch == "ABCDEF"[off] && (!want_b || buf[..] == "ABCDEF"[off + 1..off + 3]));
    }
}
