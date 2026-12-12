import std;
import io_cursor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 90 { let off = i / 10; let n = i % 10; var c = io_cursor::Cursor { pos: off }; let bytes: u8[8] = [1; 8]; let v, ok = io_cursor::read_at(c, bytes[..], n, false); let want = n > 0 && n + off <= 8;
        law(i, want, ok, c.pos == off + (if want { n } else { 0 }) && (v > 0) == want); }
}
