import os
import wave
import struct
import math

def write_wav(filename, sample_rate, duration, generator_func):
    os.makedirs(os.path.dirname(filename), exist_ok=True)
    with wave.open(filename, 'w') as f:
        f.setnchannels(1) # mono
        f.setsampwidth(2) # 16-bit
        f.setframerate(sample_rate)
        num_frames = int(sample_rate * duration)
        for i in range(num_frames):
            t = i / sample_rate
            val = generator_func(t)
            val = max(-1.0, min(1.0, val))
            sample = int(val * 32767)
            f.writeframesraw(struct.pack('<h', sample))

# 1. Jump SFX - Ascending slide
def sfx_jump(t):
    duration = 0.15
    f0, f1 = 250, 650
    phase = 2.0 * math.pi * (f0 * t + 0.5 * (f1 - f0) * t**2 / duration)
    env = 1.0 - (t / duration)
    return math.sin(phase) * env * 0.25

# 2. Coin SFX - Double ding
def sfx_coin(t):
    if t < 0.05:
        phase = 2.0 * math.pi * 660.0 * t
        env = 1.0
    else:
        phase = 2.0 * math.pi * 880.0 * (t - 0.05)
        env = 1.0 - ((t - 0.05) / 0.07)
    return math.sin(phase) * env * 0.25

# 3. Hit SFX - Low rumble crash
def sfx_hit(t):
    duration = 0.3
    f0, f1 = 180, 40
    phase = 2.0 * math.pi * (f0 * t + 0.5 * (f1 - f0) * t**2 / duration)
    noise = math.sin(t * 10000.0) * 0.15
    env = 1.0 - (t / duration)
    return (math.sin(phase) + noise) * env * 0.3

# 4. BGM Menu - Relaxing Chiptune Loop
def bgm_menu(t):
    beat = int(t / 0.25)
    notes = [
        261.63, 329.63, 392.00, 523.25,
        392.00, 329.63, 261.63, 0,
        293.66, 349.23, 440.00, 587.33,
        440.00, 349.23, 293.66, 0
    ]
    note = notes[beat % len(notes)]
    if note == 0:
        return 0.0
    note_t = t % 0.25
    env = math.exp(-12.0 * note_t)
    return math.sin(2.0 * math.pi * note * note_t) * env * 0.15

# 5. BGM Level - Upbeat Chiptune Theme
def bgm_level(t):
    beat = int(t / 0.18)
    notes = [
        329.63, 392.00, 523.25, 659.25, 523.25, 392.00, 329.63, 0,
        293.66, 349.23, 440.00, 587.33, 440.00, 349.23, 293.66, 0,
        349.23, 440.00, 523.25, 698.46, 523.25, 440.00, 349.23, 0,
        392.00, 493.88, 587.33, 783.99, 587.33, 493.88, 392.00, 0
    ]
    note = notes[beat % len(notes)]
    if note == 0:
        return 0.0
    note_t = t % 0.18
    env = math.exp(-10.0 * note_t)
    return math.sin(2.0 * math.pi * note * note_t) * env * 0.15

# 6. BGM Win - Victory Fanfare Loop
def bgm_win(t):
    beat = int(t / 0.20)
    notes = [
        523.25, 523.25, 523.25, 523.25,
        659.25, 587.33, 659.25, 783.99,
        783.99, 783.99, 783.99, 783.99,
        1046.50, 0, 1046.50, 0
    ]
    note = notes[beat % len(notes)]
    if note == 0:
        return 0.0
    note_t = t % 0.20
    env = math.exp(-8.0 * note_t)
    return math.sin(2.0 * math.pi * note * note_t) * env * 0.2

# Write files
sample_rate = 22050
write_wav("assets/audio/sfx_jump.wav", sample_rate, 0.15, sfx_jump)
write_wav("assets/audio/sfx_coin.wav", sample_rate, 0.12, sfx_coin)
write_wav("assets/audio/sfx_hit.wav", sample_rate, 0.3, sfx_hit)
write_wav("assets/audio/bgm_menu.wav", sample_rate, 4.0, bgm_menu)
write_wav("assets/audio/bgm_level.wav", sample_rate, 5.76, bgm_level)
write_wav("assets/audio/bgm_win.wav", sample_rate, 3.2, bgm_win)

print("Audio files generated successfully!")
