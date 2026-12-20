import std;
import audio_flac from "..";

fn main() {
    var f = audio_flac::FlacStreamInfo { magic_ok: true, min_block: 4096, max_block: 4096, sample_rate: 48000, channels: 2, bits_per_sample: 16, total_samples: 48000 };
    let r = audio_flac::decode_lossless(f);
    assert(r.ok && r.duration_ms == 1000 && r.pcm_bytes == 192000);

    var bad = audio_flac::FlacStreamInfo { magic_ok: true, min_block: 8, max_block: 4096, sample_rate: 48000, channels: 2, bits_per_sample: 16, total_samples: 48000 };
    let e = audio_flac::decode_lossless(bad);
    assert(!e.ok && e.rc == 2);
    assert(audio_flac::flac_diagnostic(e.rc) == "invalid_flac_block_size");
    assert(audio_flac::flac_diagnostic(0) == "ok");
    assert(audio_flac::flac_diagnostic(1) == "invalid_flac_signature");
    assert(audio_flac::flac_diagnostic(2) == "invalid_flac_block_size");
    assert(audio_flac::flac_diagnostic(3) == "invalid_stream_parameters");
    assert(audio_flac::flac_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_flac::FlacStreamInfo { magic_ok: false, min_block: 4096, max_block: 4096, sample_rate: 48000, channels: 2, bits_per_sample: 16, total_samples: 48000 };
    let cov_r_1 = audio_flac::decode_lossless(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = audio_flac::FlacStreamInfo { magic_ok: true, min_block: 4096, max_block: 4096, sample_rate: 7999, channels: 2, bits_per_sample: 16, total_samples: 48000 };
    let cov_r_2 = audio_flac::decode_lossless(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    print("E2E OK");
}
