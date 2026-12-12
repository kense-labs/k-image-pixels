namespace image_pixels;
import std;
root struct Pixels { data: u8[>..] = [], width: i64 = 0, height: i64 = 0, channels: i64 = 0, stride: i64 = 0, srgb: bool = false, }
fn pixels_diagnostic(rc: i64) -> const u8[:] {
    let msg = ["ok", "invalid dimensions", "invalid channels", "allocation limit", "outside buffer"];
    if rc < 0 || rc >= msg.len { return "unknown"; } return msg[rc];
}
fn allocate_pixels(width: i64, height: i64, channels: i64, srgb: bool, budget: i64, out: Pixels&) -> i64 {
    if width < 1 || height < 1 || width > 65535 || height > 65535 { return 1; }
    if channels < 1 || channels > 4 { return 2; }
    let stride = width * channels; let n = height * stride;
    if n > budget || n > 67108864 { return 3; }
    out.data.resize(0); out.data.resize(n, 0);
    out.width = width; out.height = height; out.channels = channels; out.stride = stride; out.srgb = srgb; return 0;
}
fn offset(p: const Pixels&, x: i64, y: i64) -> i64 {
    if x < 0 || y < 0 || x >= p.width || y >= p.height || p.width > 65535 || p.height > 65535 || p.channels < 1 || p.channels > 4 || p.stride != p.width * p.channels || p.data.len != p.stride * p.height { return -1; }
    return y * p.stride + x * p.channels;
}
fn put(p: Pixels&, x: i64, y: i64, pixel: const u8[:]) -> i64 {
    let at = offset(p, x, y); if at < 0 { return 4; } if pixel.len != p.channels { return 2; }
    for i in pixel.len { p.data[at + i] = pixel[i]; } return 0;
}
fn rgba(p: const Pixels&, x: i64, y: i64, out: u8[:]) -> i64 {
    let at = offset(p, x, y); if at < 0 || out.len < 4 { return 4; }
    for i in 3 { out[i] = if p.channels < 3 { p.data[at] } else { p.data[at + i] }; }
    out[3] = if p.channels % 2 == 0 { p.data[at + p.channels - 1] } else { 255 }; return 0;
}
