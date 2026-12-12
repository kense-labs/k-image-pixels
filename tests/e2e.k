import std;
import image_pixels from "..";
fn main() {
    var p = image_pixels::Pixels { .. }; var b = image_pixels::Pixels { .. };
    var sample: u8[4] = [12, 30, 45, 0]; var result: u8[4] = [0; 4];
    assert(image_pixels::allocate_pixels(3, 5, 4, true, 60, p) == 0 && p.data.len == 60 && p.stride == 12 && p.srgb);
    assert(image_pixels::put(p, 2, 4, sample[..]) == 0); sample[0] = 222;
    assert(image_pixels::pixels_diagnostic(image_pixels::allocate_pixels(9223372036854775807, 5, 4, false, 99, p)) == "invalid dimensions");
    assert(image_pixels::put(p, 3, 4, sample[..]) == 4 && image_pixels::rgba(p, 2, 4, result[..]) == 0 && result[0] == 12 && result[1] == 30 && result[2] == 45 && result[3] == 0);
    assert(image_pixels::allocate_pixels(1, 1, 2, false, 2, b) == 0 && image_pixels::put(b, 0, 0, sample[0..2]) == 0);
    assert(image_pixels::rgba(b, 0, 0, result[..]) == 0 && result[2] == 222 && result[3] == 30 && !b.srgb);
    assert(image_pixels::allocate_pixels(1, 1, 3, false, 3, b) == 0 && image_pixels::rgba(b, 0, 0, result[..]) == 0 && result[0] == 0 && result[3] == 255);
    assert(image_pixels::allocate_pixels(65535, 65535, 4, true, 9223372036854775807, p) == 3 && p.data[56] == 12);
    print("E2E OK");
}
