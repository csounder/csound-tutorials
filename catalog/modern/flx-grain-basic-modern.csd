<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-grain-basic-modern.csd: The Grain Opcode, Parameter by Parameter
// Bjørn Houdorf. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// First we hear each grain, but later on it sounds more like a drum roll.
greverbL@global:a init 0
greverbR@global:a init 0
gFt1@global:i = ftgen(0, 0, 1025, 20, 2, 1)  // GEN20, Hanning window for grain envelope
gFt2@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0)

instr 1                                      // Granular synthesis of soundfile
  ipitch:i = sr / ftlen(gFt2)                // Original frequency of the input sound
  dens1:k = expon:k(3, p3, 500)
  dens2:k = expon:k(4, p3, 400)
  dens3:k = expon:k(5, p3, 300)
  amp:k = line:k(1, p3, 0.05)
  a1:a = grain(1, ipitch, dens1, 0, 0, 1, gFt2, gFt1, 1)
  a2:a = grain(1, ipitch, dens2, 0, 0, 1, gFt2, gFt1, 1)
  a3:a = grain(1, ipitch, dens3, 0, 0, 1, gFt2, gFt1, 1)
  left:a = amp * (a1 + a2)
  right:a = amp * (a2 + a3)
  outs left * 0.56, right * 0.56             // Output granulation
  greverbL = greverbL + a1 + a2              // send granulation to Instr 2 (Reverb)
  greverbR = greverbR + a2 + a3
endin

instr 2                                      // Reverb
  kamp:k = line:k(0, p3, 0.08)
  aL:a = reverb(greverbL, 10 * kamp)         // reverberate what is in gareverbL
  aR:a = reverb(greverbR, 10 * kamp)         // and garaverbR
  outs (kamp * aL) * 0.56, (kamp * aR) * 0.56 // and output the result
  greverbL = 0                               // empty the receivers for the next loop
  greverbR = 0
endin
</CsInstruments>
<CsScore>
i 1 0 20  // Granulation
i 2 0 21  // Reverb
</CsScore>
</CsoundSynthesizer>
