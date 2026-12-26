<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-crickets-modern.csd: Crickets
// Hans Mikelson, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 306, 1, 306, 0, 412, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 153, .97, 153, .92, 306, .85, 412, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 1, 43, 1, 10, .5, 961, .5, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, 7, .5, 43, .5, 10, .8, 240, 1, 10, 0, 721, 0, 10, .5)  // LOOP ENVELOPE
Tab8@global:i = ftgen(8, 0, 1024, 7, .5, 43, .5, 10, .8, 300, 1, 10, 0, 661, 0, 10, .5)  // LOOP ENVELOPE
Tab6@global:i = ftgen(6, 0, 1024, 7, .9, 43, .9, 10, 1, 961, 1, 10, .9)
Tab7@global:i = ftgen(7, 0, 1024, 7, 1, 1024, 1)

// ;  Crickets
// ; by Hans Mikelson 1999
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

gloop@global:k init 0.5                         // Loop time, 0.1 to 4
grand@global:k init 0                           // Random
seed 0

turnon 10
turnon 22
instr 1999                                      // the end
  event_i "e", 0, 8
endin

instr 10
  trig:k = metro(100)
endin

instr 1
  // ; Added randomness to amplitude
  trig:k = metro(grand)
  if trig == 1 then
  ramp:k = rand:k(1)
  // kramp = kramp + .5
  endif

  if grand == 0 then
  ramp = 1
  endif

  iamp:i = 1 * p5 / 127                         // amplitude

  fqc:i = cpsmidinn(p4)

  fqc = fqc * 0.001                             // frequency modification

  puls:i = 2                                    // pulse table

  ftab:i = 3                                    // frequency table

  ltab:i = 4                                    // loop table

  lpetab:i = 8                                  // loop envelope table

  fetab:i = 6                                   // frequency envelope table

  basef:i = 19                                  // base pulse frequency

  iv:i = iamp / 10000                           // high shelf level

  kaf:k = oscili:k(2, 1 / gloop, ltab)          // pulse envelope FM
  amp1:k = oscili:k(1, 1 / gloop, lpetab)       // loop envelope

  fenv:k = oscili:k(1, 1 / gloop, fetab)        // loop frequency envelope

  amp2:k = oscili:k(1, basef * kaf, puls)       // generate pulse stream

  kamp:k = sqrt(amp1 * amp2)                    // make it rounded

  fqc1:k = oscil:k(4800 * fenv * fqc, basef * kaf, ftab) // fundamental fqc

  fqc2:k = oscil:k(9500 * fenv * fqc, basef * kaf, ftab) // overtone

  dclck:k = linsegr:k(0, 0.005, 1, 0.1, 0.001)  // declick envelope

  fnd:a = oscil:a(kamp, fqc1, 1)                // fundamental oscillator

  hrm:a = oscil:a(kamp, fqc2, 1)                // overtone oscillator

  aout:a = pareq((fnd + hrm * 0.04) * iamp * dclck, 7000, iv, 0.707, 2) // set high shelf filter low for distant crickets

  outs aout * ramp, aout * ramp
  // output the sound with panning

endin

// ; Voice "Stealing" Instrument
instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > 24 then
  turnoff2 kinstr, 1, 0.1
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds
// SCO

// CRICKET

//     Sta  Dur   Amp    Fqc  PlsTab  FqcTab  Loop  LoopFM   LoopEnv  FqcEnv Pan

// i14  0 30   3200   .858

// I14 0.75 30     5300   1.05 2       3       .6    4        8        6     .8
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
