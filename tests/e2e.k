import std;
import io_cursor from "..";

fn main() {
    var c = io_cursor::Cursor { .. };
    let a, x = io_cursor::read_at(c, "ABCD", 2, false);
    let b, y = io_cursor::read_at(c, "ABCD", 2, true);
    assert(x && y && a == 0x4142 && b == 0x4443);
    let z, ok = io_cursor::read_at(c, "ABCD", 1, false);
    assert(!ok && c.pos == 4 && io_cursor::remaining(c, 4) == 0);

    assert(io_cursor::seek(c, 1, 4) && io_cursor::remaining(c, 4) == 3);
    let pv, pok = io_cursor::peek_at(c, "ABCD", 2, false);
    assert(pok && pv == 0x4243 && c.pos == 1);
    let ch, cok = io_cursor::read_u8(c, "ABCD");
    assert(cok && ch == 'B' && c.pos == 2);
    var dst: u8[2] = [0; 2];
    assert(io_cursor::read_bytes(c, "ABCD", dst[..]) && dst[..] == "CD" && c.pos == 4);
    assert(io_cursor::seek(c, 0, 4) && io_cursor::skip(c, 3, 4) && c.pos == 3);
    assert(!io_cursor::skip(c, 2, 4) && !io_cursor::seek(c, 5, 4));
    print("E2E OK");
}
