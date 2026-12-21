namespace audio_flac;

import std;
import .internal.audio_flac_core;

struct FlacStreamInfo {
    magic_ok:        bool = true,
    min_block:       i64  = 4096,
    max_block:       i64  = 4096,
    sample_rate:     i64  = 44100,
    channels:        i64  = 2,
    bits_per_sample: i64  = 16,
    total_samples:   i64  = 44100,
}

struct FlacResult {
    ok:          bool = false,
    rc:          i64  = 0,
    duration_ms: i64  = 0,
    pcm_bytes:   i64  = 0,
}

inline fn flac_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_flac_signature"; }
    if rc == 2 { return "invalid_flac_block_size"; }
    if rc == 3 { return "invalid_stream_parameters"; }
    return "unknown_error";
}

inline fn decode_lossless(req: FlacStreamInfo&) -> FlacResult {
    if !req.magic_ok {
        return FlacResult { ok: false, rc: 1, .. };
    }
    if req.min_block < 16 || req.max_block < req.min_block || req.max_block > 65535 {
        return FlacResult { ok: false, rc: 2, .. };
    }
    if req.sample_rate < 8000 || req.sample_rate > 192000 || req.channels < 1 || req.channels > 8 || req.bits_per_sample < 4 || req.bits_per_sample > 32 || req.total_samples < 0 {
        return FlacResult { ok: false, rc: 3, .. };
    }
    let bps = (req.bits_per_sample + 7) / 8;
    return FlacResult {
        ok:          true,
        rc:          0,
        duration_ms: audio_flac_core::duration_ms(req.total_samples, req.sample_rate),
        pcm_bytes:   req.total_samples * req.channels * bps,
    };
}
