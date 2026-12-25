<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-grain-model-modern.csd: Grain Explorer
// Richard Boulanger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

// GRAINMIDI.CSD - Dr. Richard Boulanger
// opcodes
// ar  grain  xamp, xpitch, xdens, kampoff, kpitchoff, kgdur, igfn, iwfn, imgdur [, igrnd]
// ctrlinit  ichnl, ictlno1, ival1 [, ictlno2] [, ival2] [, ictlno3] [, ival3] [,...ival32]
// icps  cpsmidib  [irange]
// iamp ampmidi iscal [, ifn]
// kdest  midic7  ictlno, kmin, kmax [, ifn]
// ar  linenr  xamp, irise, idec, iatdec
// out   asig
// dispfft xsig, iprd, iwsiz [, iwtyp] [, idbout] [, iwtflg]
// note on
// Note # = base pitch, Velocity = 0->10000
// controllers
// 7 = volume, 10 = base pitch offset, 11 = grain density,
// 12 = random amplitude offset, 13 = random pitch offset, 14 = grain duration

instr 1

  icps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  vol:k init 0.370079     // controller 7, 0 to 1
  kcps:k init 78.7402     // controller 10, 0 to 10000
  dens:k init 244.102     // controller 11, .01 to 1000
  ampoff:k init 8307.09   // controller 12, 1000 to 30000
  ptchoff:k init 787.411  // controller 13, .01 to 10000
  gdur:k init 0.00843307  // controller 14, .001 to .06

  a1:a = grain(amp, icps + kcps, dens, ampoff, ptchoff, gdur, 1, 3, 0.1)
  a2:a = linenr:a(a1 * vol, 0.01, 1, 0.01)
  outall a2 / 32768

  // dispfft a1, .25, 512

endin
</CsInstruments>
<CsScore>
// GENS
//  GEN10ï¿½--ï¿½      Generate composite waveforms made up of weighted sums of simple sinusoids.
//  f# time size  10  str1  str2  str3  str4  ...
//  GEN20ï¿½--ï¿½      Generates functions of different windows.
// f# time size 20 window max [opt]
// 1 = Hamming, 2 = Hanning, 3 = Bartlett ( triangle), 4 = Blackman ( 3-term), 5 = Blackman - Harris ( 4-term)
// 6 = Gaussian, 7 = Kaiser, 8 = Rectangle, 9 = Sync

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
