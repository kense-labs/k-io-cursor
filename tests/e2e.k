import std;
import io_cursor from "..";

fn main() {
    var c = io_cursor::Cursor { .. }; let a, x = io_cursor::read_at(c, "ABCD", 2, false); let b, y = io_cursor::read_at(c, "ABCD", 2, true); assert(x && y && a == 0x4142 && b == 0x4443); let z, ok = io_cursor::read_at(c, "ABCD", 1, false); assert(!ok && c.pos == 4);
    print("E2E OK");
}
