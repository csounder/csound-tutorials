<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-micro-tables-modern.csd: One Keyboard, Many Tunings
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 64, -2, 12, 2, 261.626, 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, 1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2)
Tab2@global:i = ftgen(2, 0, 64, -2, 24, 2, 261.626, 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, 1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, 1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, 1.9430623, 2)
Tab3@global:i = ftgen(3, 0, 64, -2, 12, .5, 261.626, 60, 2, 1.8877471, 1.7817962, 1.6817917, 1.5874001, 1.4983063, 1.414213, 1.33483924, 1.2599207, 1.1892069, 1.1224619, 1.059463, 1)
Tab4@global:i = ftgen(4, 0, 64, -2, 24, .5, 261.626, 60, 2, 1.9430623, 1.8877471, 1.8340067, 1.7817962, 1.73107, 1.6817917, 1.6339145, 1.5874001, 1.54221, 1.4983063, 1.4556525, 1.414213, 1.3739531, 1.33483924, 1.2968391, 1.2599207, 1.2240532, 1.1892069, 1.1553525, 1.1224619, 1.0905076, 1.059463, 1.0293022, 1)
Tab5@global:i = ftgen(5, 0, 64, -2, 10, 2, 261.626, 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, 1.5157165, 1.6245047, 1.7411011, 1.8660659, 2)
Tab7@global:i = ftgen(7, 0, 64, -2, 12, 2, 261.626, 60, 1, 1.066667, 1.125, 1.2, 1.25, 1.333333, 1.40625, 1.5, 1.6, 1.666667, 1.8, 1.875, 2)
Tab99@global:i = ftgen(99, 0, 2048, 10, 1, 0.5, 0.2, .1, .05, .025, .0125, .00625)

instr 1

  ktable:k init 0                      // Tuning_Table

  cps:i = cpstuni(p4, 1 + i(ktable))   // pitch values are read in from the MIDI keyboard but they are transformed according to the rules laid down in the tuning tables
  amp:i = 0.2 * p5 / 127               // key velocities read in from MIDI keyboard

  // percussive-type amplitude envelope
  // | attack_time |   | decay_time |      | release_time |
  env:a = expsegr:a(0.001, 0.01, 1, 5, 0.001, 2, 0.001)
  sig:a = oscil:a(env * amp, cps, 99)  // create an audio signal using as oscillator based on function table 99
  cfoct:i = 6 + p5 * (12 - (6)) / 127
  sig = butlp(sig, cpsoct(cfoct))
  outs sig, sig                        // send the audio signal created by the oscillator to the speakers
endin
</CsInstruments>
<CsScore>
// TUNING TABLES:
// STANDARD
// Fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|-12-|
// QUARTER TONES
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15--|16|17|18|19--|20|21|22|23|-24-|
// STANDARD REVERSED
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|-12-|
// QUARTER TONES REVERSED
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15--|16|17|18|19--|20|21|22|23|-24-|
// DECATONIC
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|
// THIRD TONES
// fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|33|34|35|36|
f 6 0 64 -2 36 2 261.626 60 1 1.0194406 1.0392591 1.059463 1.0800596 1.1010566 1.1224618 1.1442831
    1.1665286 1.1892067 1.2123255 1.2358939 1.2599204 1.284414 1.3093838 1.334839 1.3607891
    1.3872436 1.4142125 1.4417056 1.4697332 1.4983057 1.5274337 1.5571279 1.5873994 1.6182594
    1.6497193 1.6817909 1.7144859 1.7478165 1.7817951 1.8164343 1.8517469 1.8877459 1.9244448
    1.9618572 2
// JUST INTONATION
// Fn_num | init_time | size | gen_routine | num_grades | repeat | base_freq | base_key_midi | tuning_ratios:-0-|1|2|3|4|5|6|7|8|9|10|11|-12-|

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
