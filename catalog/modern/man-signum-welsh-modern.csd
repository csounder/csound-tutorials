<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-signum-welsh-modern.csd: Signum: a Sine Becomes a Switch
// tgrey. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by tgrey - 2020

instr 1
  Freq:i = p4
  iMode:i = p5

  // generate a sine lfo @5hz
  Mod:k = lfo:k(1, 5)

  // if p5 is non-zero, take the negative/positive sign of the lfo
  // this squares off the lfo!
  if (iMode != 0) then
  Mod = signum:k(Mod)
  endif

  // gerate signal with modulation included
  Sig:a = poscil:a(Mod, Freq)

  outs Sig * 0.85, Sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 .5 440 0
i 1 + .  550 0
i 1 + .  660 1  // this event gets "squared" modulation due to non-zero p5
</CsScore>
</CsoundSynthesizer>
