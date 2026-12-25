<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-speech-compressor-modern.csd: A Compressor in Csound Code
// Erez Webman. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Written by Erez Webman (C).

// global reader from input wav file
instr 2
  gsig@global:a = soundin("speech1.aif")
endin

instr 1
  // initialization
  hedroom:i = 0
  freq:i = p4
  thresh:i = p5
  ratio:i = 1 / p6
  reamp:i = ampdb(p7)
  iq:i = 2.85
  cfreq:i = p8
  disp:i = p9
  // input file + filtering
  ain:a = gsig
  ain = butterbp(ain, freq, freq / iq)
  ain = butterbp(ain, freq, freq / iq)
  ain = butterbp(ain, freq, freq / iq)
  ain = butterbp(ain, freq, freq / iq)
  // envelope follower
  env:k = rms(ain, cfreq)
  env = dbamp(env + 0.00001) - hedroom
  // calculate amplitude reduction (in db)
  kreduce:k = (env >= thresh ? (env - thresh) * (ratio - 1) : 0)
  areduce:a = interp(kreduce)
  areduce = butterlp(areduce, cfreq)
  // perform the actual compression
  aout:a = ain * ampdb(areduce) * reamp
  outall aout * 0.88
endin
</CsInstruments>
<CsScore>
i 2 0 8  // global sound reader

// t freqthresh--ratio--reamp-cfreq-disp
i 1 0 8 32    0   1   0  20 0
i 1 0 . 40    .   .   .  .  .
i 1 0 . 50    .   .   .  .  .
i 1 0 . 63    .   .   .  .  .
i 1 0 . 80    .   .   .  .  .
i 1 0 . 101   .   .   .  .  .
i 1 0 . 127   .   .   .  .  .
i 1 0 . 160   .   .   .  .  .
i 1 0 . 201   .   .   .  .  .
i 1 0 . 253   .   .   .  .  .
i 1 0 . 320   .   .   .  .  .
i 1 0 . 403   .   .   .  .  .
i 1 0 . 508   -30 2.5 9  40 .
i 1 0 . 640   .   2.7 11 .  .
i 1 0 . 806   .   2.9 13 .  .
i 1 0 . 1016  -35 3.1 15 .  .
i 1 0 . 1280  .   3.4 .  .  .
i 1 0 . 1613  .   .   .  .  .
i 1 0 . 2032  -40 .   .  .  .
i 1 0 . 2560  .   3.2 .  .  .
i 1 0 . 3225  -45 3   12 .  .
i 1 0 . 4064  .   2   .  .  .
i 1 0 . 5120  .   1   .  20 .
i 1 0 . 6451  .   .   .  .  .
i 1 0 . 8127  .   .   .  .  .
i 1 0 . 10240 .   .   .  .  .
i 1 0 . 12902 .   .   .  .  .
i 1 0 . 16255 .   .   .  .  .
i 1 0 . 20480 .   .   .  .  .

e
</CsScore>
</CsoundSynthesizer>
