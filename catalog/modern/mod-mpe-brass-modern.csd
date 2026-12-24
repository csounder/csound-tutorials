<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-mpe-brass-modern.csd: Brass Pad for a Soft Keyboard
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// global effects def
greverb@global:a init 0
gdelayl@global:a init 0
gdelayr@global:a init 0

// global panning setup
gpanshift1@global:a init -0.1
gpanshift2@global:a init 0.2
gpanshift3@global:a init -0.2
gpanshift4@global:a init 0.3
gpanshift5@global:a init -0.3
gpanshift6@global:a init 0.4
gpanshift7@global:a init -0.4
gpanshift8@global:a init 0.5

// mpe setup

instr 1

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift1)) * 0.17, (flt * (1 - gpanshift1)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift1)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift1)         // delay send r with panning

endin

instr 2

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift2)) * 0.17, (flt * (1 - gpanshift2)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift2)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift2)         // delay send r with panning

endin

instr 3

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift3)) * 0.17, (flt * (1 - gpanshift3)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift3)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift3)         // delay send r with panning

endin

instr 4

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift4)) * 0.17, (flt * (1 - gpanshift4)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift4)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift4)         // delay send r with panning

endin

instr 5

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift5)) * 0.17, (flt * (1 - gpanshift5)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift5)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift5)         // delay send r with panning

endin

instr 6

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift6)) * 0.17, (flt * (1 - gpanshift6)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift6)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift6)         // delay send r with panning

endin

instr 7

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift7)) * 0.17, (flt * (1 - gpanshift7)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift7)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift7)         // delay send r with panning

endin

instr 8

  kn:k = rand:k(128)                            // generate a random panning value

  amp:k = 5000                                  // instrumet amp
  aft:k init 0
  kpitch:k = cpsmidinn(p4)

  ampmod:k = madsr:k(0.2, 0.2, 0.8, 1)

  a1:a = vco2(amp * ampmod + aft * 50, kpitch)  // simple vco with amp modulating the loudness, also aftertouch is modulating the loudness slightly
  aftmod:k = port(aft * kpitch, 0.02)           // make aftertouch to filter modulation more smoother
  flt:a = mvclpf3(a1, 500 + kpitch / 1.5 + aftmod / 2, 0.2) // 3pole filter with aftertouch mod
  outs (flt * (1 + gpanshift8)) * 0.17, (flt * (1 - gpanshift8)) * 0.17
  vincr greverb, flt                            // reverb send
  vincr gdelayl, flt * (1 + gpanshift8)         // delay send l with panning
  vincr gdelayr, flt * (1 - gpanshift8)         // delay send r with panning

endin

instr 98
  dell:a init 0
  delr:a init 0
  dell = delay(gdelayl + dell * 0.3, 0.5)
  sigl:a = moogvcf(dell, 1500, 0.6, 1)          // color feedback
  delr = delay(gdelayr + dell * 0.3, 0.75)
  sigr:a = moogvcf(delr, 1500, 0.6, 1)          // color feedback
  gdelayr = 0
  gdelayl = 0
  outs sigl * 0.17, sigr * 0.17

endin

instr 99

  reverbl:a, reverbr:a reverbsc greverb, greverb, 0.85, 10000
  outs (reverbl / 2) * 0.17, (reverbr / 2) * 0.17

  greverb = 0
endin
</CsInstruments>
<CsScore>
i 98 0 14
i 99 0 14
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
