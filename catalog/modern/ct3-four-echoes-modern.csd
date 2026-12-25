<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-four-echoes-modern.csd: Bell with Four Echoes
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // a sine wave

instr 1

  env:k = expon:k(1, p3, 0.0001)  // expon envelope
  sig:a = foscil(p4 * env, cpspch(p5), 1, 1.414, 2, 1) // an FM bell
  del1:a = delay(sig, 0.2)        // delay .2 seconds
  del2:a = delay(sig, 0.4)        // delay .4 seconds
  del3:a = delay(sig, 0.6)        // delay .6 seconds
  del4:a = delay(sig, 0.8)        // delay .8 seconds
  del5:a = delay(sig, 1.0)        // delay 1 seconds
  sig = sig + del1 * 0.9 + del2 * 0.7 + del3 * 0.5 + del4 * 0.3 + del5 * 0.1
  outall sig

endin
</CsInstruments>
<CsScore>
//        st      dur     amp        pitch

i 1 0 2 .854 8.00  // middle C played for 2 seconds
</CsScore>
</CsoundSynthesizer>
