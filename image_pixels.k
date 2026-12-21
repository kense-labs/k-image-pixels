namespace image_pixels;
import std;
root struct Pixels { data: u8[>..] = [], width: i64 = 0, height: i64 = 0, channels: i64 = 0, stride: i64 = 0, srgb: bool = false, }
inline fn pixels_diagnostic(rc: i64) -> const u8[:] {
    let msg = ["ok", "invalid dimensions", "invalid channels", "allocation limit", "outside buffer"];
    if rc < 0 || rc >= msg.len { return "unknown"; } return msg[rc];
}
inline fn allocate_pixels(width: i64, height: i64, channels: i64, srgb: bool, budget: i64, out: Pixels&) -> i64 {
    if width < 1 || height < 1 || width > 65535 || height > 65535 { return 1; }
    if channels < 1 || channels > 4 { return 2; }
    let stride = width * channels; let n = height * stride;
    if n > budget || n > 67108864 { return 3; }
    out.data.resize(0); out.data.resize(n, 0);
    out.width = width; out.height = height; out.channels = channels; out.stride = stride; out.srgb = srgb; return 0;
}
inline fn offset(p: const Pixels&, x: i64, y: i64) -> i64 {
    if x < 0 || y < 0 || x >= p.width || y >= p.height || p.width > 65535 || p.height > 65535 || p.channels < 1 || p.channels > 4 || p.stride != p.width * p.channels || p.data.len != p.stride * p.height { return -1; }
    return y * p.stride + x * p.channels;
}
fn put(p: Pixels&, x: i64, y: i64, pixel: const u8[:]) -> i64 {
    let at = offset(p, x, y); if at < 0 { return 4; } if pixel.len != p.channels || at + pixel.len > p.data.len { return 2; }
    let dst = p.data[at..at + pixel.len];
    for i in pixel.len { dst[i] = pixel[i]; } return 0;
}
fn rgba(p: const Pixels&, x: i64, y: i64, out: u8[:]) -> i64 {
    let at = offset(p, x, y); if at < 0 || out.len < 4 || at + p.channels > p.data.len { return 4; }
    let src = p.data[at..at + p.channels];
    if p.channels < 3 { out[0] = src[0]; out[1] = src[0]; out[2] = src[0]; }
    else { out[0] = src[0]; out[1] = src[1]; out[2] = src[2]; }
    out[3] = if (p.channels & 1) == 0 { src[p.channels - 1] } else { 255 }; return 0;
}
