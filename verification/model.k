import std;
import audio_flac from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mbs: i64[3] = [8, 16, 4096];
    let chs: i64[2] = [0, 2];
    for mi in 0..3 {
        for ci in 0..2 {
            for mg in 0..2 {
                let mb = mbs[mi];
                let ch = chs[ci];
                var f = audio_flac::FlacStreamInfo {
                    magic_ok: mg == 1, min_block: mb, max_block: 4096, sample_rate: 48000, channels: ch, bits_per_sample: 16, total_samples: 48000,
                };
                let res = audio_flac::decode_lossless(f);
                let exp = (mg == 1) && (mb >= 16) && (ch >= 1);
                let post = if exp {
                    res.rc == 0 && res.duration_ms == 1000 && res.pcm_bytes == 192000
                } else {
                    res.rc > 0 && res.pcm_bytes == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
