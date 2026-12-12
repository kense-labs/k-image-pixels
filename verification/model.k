import std;
import image_pixels from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for w in 6 { for h in 6 { for c in 6 { for gap in 3 {
        var p = image_pixels::Pixels { .. }; p.data.push(99);
        let n = (w - 1) * (h - 1) * c;
        let rc = image_pixels::allocate_pixels(w - 1, h - 1, c, true, n + gap - 1, p);
        let want = w >= 2 && h >= 2 && c >= 1 && c <= 4 && gap >= 1;
        var ok = p.data.len == 1 && p.data[0] == 99 && p.width == 0 && !p.srgb;
        if want {
            ok = p.data.len == n && p.srgb && p.channels == c && p.width == w - 1 && p.height == h - 1;
            var pos = 0;
            for y in h - 1 { for x in w - 1 { ok = ok && image_pixels::offset(p, x, y) == pos; pos += c; } }
            for v in p.data { ok = ok && v == 0; }
        }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
