<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 607-modern.csd: An Acoustically Viable FM Instrument
// Stephen David Beck. From The Csound Book, chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 128, 10, 1)  // sine
AmpAttack@global:i  = ftgen(90, 0, 128, -5, 2, 60, 2, 15, 1.25, 5, .75, 5, .6, 5, .45, 38, .45)  // attack: louder is shorter
AmpDecay@global:i   = ftgen(91, 0, 128, -5, .5, 60, .5, 15, .7, 5, 1, 5, 1.2, 5, 1.75, 38, 1.75)  // decay: louder is longer
OctAttack@global:i  = ftgen(92, 0, 128, -7, 2, 60, 2, 15, 1.5, 5, 1, 10, 1, 38, .25)  // attack: higher is shorter
OctDecay@global:i   = ftgen(93, 0, 128, -7, 1.5, 50, 1.5, 25, 1, 15, 1, 38, .5)  // decay: higher is shorter
IndexScale@global:i = ftgen(94, 0, 128, -5, .5, 60, .5, 15, .7, 5, 1, 5, 1.5, 5, 2.25, 38, 3)  // index: louder is brighter

instr 607                                    // FM with pitch and amplitude mapped to envelope and spectra
  level:i = p4                                 // in dB, where 96 is full scale
  freq:i = cpspch(p5)
  octave:i = octpch(p5) * 10
  wave:i = p6
  index:i = p9

  attack:i = p7 * table:i(level, AmpAttack) * table:i(octave, OctAttack)
  decay:i = p8 * table:i(level, AmpDecay) * table:i(octave, OctDecay)
  p3 = max(p3, attack) + decay               // the note lasts long enough for its own decay

  env:k = linen(ampdbfs(level - 96), attack, p3, decay)
  bright:k = linen(index * table:i(level, IndexScale), attack, p3, decay)
  outall(foscil(env, freq, 1, 1, bright, wave))
endin
</CsInstruments>
<CsScore>
// across pitch, loud
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   85  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
// across pitch, moderate
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   75  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
// across pitch, soft
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   60  6.00   1    .2   .2   1
i 607  +     .    .   6.03
i 607  +     .    .   6.06
i 607  +     .    .   6.09
i 607  +     .    .   7.00
i 607  +     .    .   7.03
i 607  +     .    .   7.06
i 607  +     .    .   7.09
i 607  +     .    .   8.00
i 607  +     .    .   8.03
i 607  +     .    .   8.06
i 607  +     .    .   8.09
i 607  +     .    .   9.00
i 607  +     .    .   9.03
i 607  +     .    .   9.06
i 607  +     .    .   9.09
i 607  +     .    .   10.00
s
// across amplitude, low pitch
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  6.00   1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
s
// across amplitude, middle pitch
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  8.00   1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
s
// across amplitude, high pitch
//ins  strt  dur  dB  pch    fun  att  dec  index
i 607  0     .5   40  10.00  1    .2   .2   1
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    <
i 607  +     .    85
</CsScore>
</CsoundSynthesizer>
