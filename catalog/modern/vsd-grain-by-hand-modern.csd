<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-grain-by-hand-modern.csd: Virtual Sound: Grains without a Grain Opcode
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// grain1.orc

instr 1
  setksmps 1
  skip1:i = 0
  skip2:i = 0
  amp:i = p4
  frq:i = p5
  ifrqrnd:i = p5 / 20
  dur:i = p6                               // grain duration: each grain is followed by
  // a pause, itself lasting idur seconds
  atkdec:i = p7                            // rise time and decay time (symmetrical envelopes)

label:

  env1:k = linseg:k(0, atkdec, amp, dur - atkdec * 2, amp, atkdec, 0, dur, 0)
  // the grain envelope is followed by a pause, of the same     ; ; duration as the grain duration

  kfrqrnd:k = rand:k(ifrqrnd, -1)          // random frequency values
  a1:a = oscili:a(env1, frq + kfrqrnd, 1)  // grain signal

  timout 0, dur * 2, contin                // these opcodes "re-initialize"
  // the grain envelope every
  // idur*2 seconds.
  reinit label                             // that way, many grains are generated for each note in the
contin:
  rireturn                                 // score (see section 17.3)

  envt:k = linseg:k(0, p3 * 0.25, 1, p3 * 0.5, 1, p3 * 0.25, 0) // overall amplitude envelope
  outall a1 * envt
endin
</CsInstruments>
<CsScore>
// grain1.sco
// ins act note_dur amp frq grain_dur rise/dec time
i 1 0  5 .214 1000 .02  .005
i 1 .1 5 .    1002 .023 .005
i 1 .2 5 .    1001 .018 .005
i 1 .3 5 .    999  .015 .005
i 1 .4 5 .    998  .011 .005
</CsScore>
</CsoundSynthesizer>
