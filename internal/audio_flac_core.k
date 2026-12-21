namespace audio_flac_core;

import std;

inline fn duration_ms(total_samples: i64, sr: i64) -> i64 {
    return (total_samples * 1000) / sr;
}
