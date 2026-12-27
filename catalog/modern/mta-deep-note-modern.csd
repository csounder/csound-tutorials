<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-deep-note-modern.csd: Deep Note, a Reconstruction
// Quetzel Herzig. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, .5, .333, .25, .2, .167, .1428, .125, .111, .1, .0909, .0833, .0769)  // hi-res sawtooth with 12 harmonics (Moorer mentioned that he used a synthesised cello with 12 audible harmonics in the original sound)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1)  // hecka hi-res SINE

// 0dbfs = 1.0

// recreating andy moorer's thx "deep note" from 1982
// patch by quetzel herzig

instr 1                                                   // 12 harmonic sawtooth voice

  kdest:k[] = fillarray:k(75, 75, 150, 150, 300, 600, 1200, 2400, 4800) // array of destination frequencies, doubled bass frequencies to increase chance of bass voices || call w/ "kdest[1]", etc.

  seed 0                                                  // ensures that "bexprnd" opcodes generate new values each initialization

  kcount:k = active:k(1)
  dest:i = betarand:i(8, 1, 1)                            // random floating point [-2.5,2.5]
  dest2:i = int(dest)                                     // converts "idest" to integer 0-5 to feed array call

  irand:i = betarand:i(1, 1, 1)                           // discrete random number to feed to frequency lfo phase
  amp:i = ampdb(p4)
  ipan:i = bexprnd:i(0.5)                                 // initializes random pan postion (-0.5,0.5)
  ifreq:i = bexprnd:i(100)
  freq2:i = 300 + ifreq                                   // offsets static (-100,100) range to a center value of 300 making the range (200,400)
  pfreq:i = 100 + ifreq                                   // moves freq value (-100,100) into the postive value range (0,200)
  sweep:k = transeg:k(0, 8, 0, 0.1, 6, 0.99, 1)
  flfo:k = oscil3:k(0.01 * (pfreq / 200), 0.1, 2, irand)  // pitch drift w/scaling for fundemental & random phase init
  kfreq:k = ((1 - sweep) * freq2) + (sweep * kdest[dest2]) // utilizes ksweep envelope to move between initial random frequencies and the destination frequencies from the array
  rtl:k = sqrt(2) / 2 * cos(ipan) + sin(ipan)             // constant power panning
  rtr:k = sqrt(2) / 2 * cos(ipan) - sin(ipan)

  osc:a = oscil:a(amp / kcount * (1 / kfreq * 3 + 1), kfreq + (kfreq * flfo), 1) // THE CORE SOUND || divides dB value by # of the active voices (updated at k-rate) then weights bass frequencies a little louder (needs some tweaking)
  filt:a = butterlp(osc, kfreq * 5)                       // 2-pole LPF to tame higher harmonics
  aout:a = linen:a(filt, 15, 25, 1)                       // master volume envelope for fade-in and fade-out
  ball:a = aout * rtl
  balr:a = aout * rtr
  outs (ball / 32768) * 0.51, (balr / 32768) * 0.51

endin
</CsInstruments>
<CsScore>
// FTABLE
// f#    t size    GEN    stufff

i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
i 1 0 25 95
e
</CsScore>
</CsoundSynthesizer>
