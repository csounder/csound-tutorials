<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-wguidecl-modern.csd: Waveguide Strings
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 124, 1, 800, 0)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 800, 1, 124, 0)
Tab3@global:i = ftgen(3, 0, 1024, 8, 1, 512, .8, 512, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, 1, 1, 1, 1, 1)
Tab7@global:i = ftgen(7, 0, 1024, 8, 1, 512, .1, 128, 1, 384, 1)
Tab8@global:i = ftgen(8, 0, 1024, 8, 0, 512, 1, 512, 1)

instr 1
  // sort of karplus-strong string

  damp:i = 5000
  ipitch:i = 440
  period:i = 1000 / ipitch
  isc:i = 100
  feed:a init 0

  impl:a = oscilx(10000, ipitch, 1, 1)

  refl:a = tone(impl + feed, damp)
  aout:a = atone(refl, damp)
  feed = vdelay(refl, period, 1000)
  outs (aout * isc) / 54613, (aout * isc) / 54613
endin

instr 2
  // waveguide plucked string

  damp:i = 4000
  ipitch:i = 440
  isc:i = 50
  right:a init 0
  left:a init 0

  // simple waveguide plucked string model.  not worth looking over!

  impl:a = oscilx(10000, ipitch / 2, 1, 1)  // initial state of string
  impr:a = oscilx(10000, ipitch / 2, 2, 1)

  // kpitch   oscil     ipitch, 1/p3, 3
  kpitch:k = ipitch

  nrefl:a = tone(impl - right, damp)        // reflect on nut
  outn:a = atone(nrefl, damp)               // pick sound from nut
  left = vdelay(nrefl, 500 / kpitch, 1000)  // go to bridge
  brefl:a = tone(impr - left, damp)         // reflect on bridge
  outb:a = atone(brefl, damp)               // pick sound from bridge
  right = vdelay(brefl, 500 / kpitch, 1000) // go back to the nut
  outs (outn * isc) / 54613, (outb * isc) / 54613
endin

instr 3
  // waveguide clarinet

  // interesting points in the extended csound implementation:
  // the "AM" factor for ipmax = 10 takes small values like .005 - .02.
  // if the value is small (.005) then the reed takes more time to respond
  // to the mouth pressure.  for values bigger than .03 strange things happen.
  // i will assume that they are multiphonics or some overflow of air.
  // if "ipmax" is lowered then these numbers change.  "ipmax" does not need
  // values much bigger than 10 since overflow and feedback show up.
  // "AM" and" "ipmax" determine reed stiffness and embrochure  ( how tight
  // the reed is pressed by the player).
  // "idamp" according to my acoustics book should be between 1400HZ to 2000HZ.
  // 1000HZ sounds fine to me!
  // for some reason pitch is in the wrong octave.  i try to bring it up by
  // multiplying it by 2 but i thing it's still off.
  // "a growl" is a simple simulation of the growling sax players do to get
  // multiphonics.  if "agrowl" is used with "AM" equal to .03 and a low
  // cuttof frequency for the bell i get a harmonic.
  // in mit's csound implementation the instrument behaves and sounds much different.
  // the harmonic trick does not work and the cutoff frequency sounds good at 1800HZ.

  // init section

  damp:i = 1200                             // determines brightness of clarinet
  ipitch:i = 4 * cpspch(p4)                 // pitch (something's wrong here! but it works)
  pmax:i = 10                               // max mouth pressure
  vol:i = 1000                              // bring to audible level factor
  pbp:a init 0                              // init the returning pressure wave

  // control section
  apm:a = linseg:a(0, p3 / 2, pmax, p3 / 8, 0, 3 * p3 / 8, 0) // mouth pressure

  // apm      linseg    0, .2, ipmax, .5, ipmax/2, p3-.7, 0

  am:a = a(0.01)                            // embrochure/reed stiffness factor
  // am       linseg    .05, .02,.02, p3-.02, .02

  krand:k = rand:k(1)                       // random element
  krand = port(krand, 1 / kr)
  apm = apm - (krand * pmax) / 10

  kvs:k = line:k(0, p3, 1)                  // simple time varying vibrato
  kpitch:k = oscil:k(kvs * p6, kvs * 5, 4)
  // kbend    oscil     1000, 1/p3, p5
  bend:k = 0
  kpitch = ipitch - kpitch + bend + krand * 50
  // agrowl   oscil     apm, .5, 5                         ;GROWLING
  // apm      =         agrowl

  // waveguide starts here
  // the ugly variable names mean:
  // apdp:             Closed reed pressure drop
  // apbp, apbm:  Traveling pressure waves
  // atr:              Reed responce to pressure
  // abell:       Pressure wave at bell
  // arefl:       Reflected pressure wave at bell
  // aout:             Output from bell

  pdp:a = 2 * pbp - apm
  atr:a = 1 - am * (pdp - pmax)
  // atr      reed      apdp, ipmax, am          ;MY REED OPCODE (NOT USED NOW)
  pbm:a = apm / 2 + atr * pdp / 2           // start from reed

  bell:a = vdelay(pbm, 500 / kpitch, 1000)  // go to bell
  refl:a = tone(-bell, damp)                // damp/reflect on bell
  aout:a = atone(bell, damp)                // get out of bell
  pbp = vdelay(refl, 500 / kpitch, 1000)    // go back to reed

  outs (aout * vol) / 54613, (aout * vol) / 54613 // give it to me!
endin
</CsInstruments>
<CsScore>
// f6 0 32768 1 10 0 1 1

// i1 0 2
i 2 0 2
// i3 0 2 8.00 7 25
// i3 4 2 9.04 8 100
// I4 0 2
</CsScore>
</CsoundSynthesizer>
